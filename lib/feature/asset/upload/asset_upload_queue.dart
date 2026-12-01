import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/feature/asset/picker/asset_key.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Stores [bytes] as an asset under [key], shown as [displayName].
typedef AssetFileUpload =
    Future<AssetModel> Function({
      required String key,
      required String displayName,
      required String fileName,
      required List<int> bytes,
      ProgressCallback? onSendProgress,
    });

/// Where an upload of the queue stands. A stored file leaves the queue.
enum AssetUploadStage { waiting, uploading, failed }

/// Why an upload failed.
enum AssetUploadProblem {
  /// Not of the [AssetUploadQueue.extension], so never tried.
  unsupported,

  /// Larger than [maxAssetFileBytes].
  tooLarge,

  /// The file could not be read.
  readFailed,

  /// The key and every numbered variant of it is taken.
  keyTaken,

  /// The backend refused the file, see [AssetUpload.message].
  uploadFailed,
}

/// One file in the [AssetUploadQueue]. Notifies when its stage or progress
/// changes, so only its card is built again.
class AssetUpload extends ChangeNotifier {
  AssetUpload._(this.file, this._namespace, this.keyPath);

  final PendingAssetFile file;

  /// The namespace of the key the file is stored under.
  final String _namespace;

  /// The key the file is stored under, without namespace, e.g. `ui/click`;
  /// a taken key gets a number appended.
  final String keyPath;

  String get name => file.name;

  AssetUploadStage _stage = AssetUploadStage.waiting;
  AssetUploadStage get stage => _stage;

  /// How much of the file went up, from 0 to 1, or null while unknown.
  double? _progress;
  double? get progress => _progress;

  AssetUploadProblem? _problem;
  AssetUploadProblem? get problem => _problem;

  /// The backend's reason for [AssetUploadProblem.uploadFailed], when it
  /// gave one.
  String? _message;
  String? get message => _message;

  /// The size of a file too large to upload.
  int? _size;
  int? get size => _size;

  /// Whether trying again may succeed; a file of the wrong type or size
  /// stays wrong.
  bool get retryable =>
      _stage == AssetUploadStage.failed &&
      _problem != AssetUploadProblem.unsupported &&
      _problem != AssetUploadProblem.tooLarge;

  void _moveTo(AssetUploadStage stage) {
    _stage = stage;
    _progress = null;
    if (stage != AssetUploadStage.failed) {
      _problem = null;
      _message = null;
    }
    notifyListeners();
  }

  void _fail(AssetUploadProblem problem, {String? message, int? size}) {
    _problem = problem;
    _message = message;
    _size = size;
    _moveTo(AssetUploadStage.failed);
  }

  void _setProgress(int sent, int total) {
    if (total <= 0 || _stage != AssetUploadStage.uploading) return;
    _progress = (sent / total).clamp(0.0, 1.0);
    notifyListeners();
  }
}

/// Uploads files of one [extension] one after another and hands each stored
/// asset to [onStored].
///
/// A taken key doesn't stop a file: it is stored under the next free
/// numbered key, e.g. `ui/click_2`. A file whose content is already stored,
/// found by [findSame] or stored earlier by this queue, is not stored again:
/// the stored asset goes to [onAlreadyStored]. Notifies when an upload is
/// added or leaves; each [AssetUpload] notifies about its own progress.
class AssetUploadQueue extends ChangeNotifier {
  AssetUploadQueue({
    required this.upload,
    required this.onStored,
    required this.extension,
    this.findSame,
    this.onAlreadyStored,
    this.maxKeyTries = 20,
  });

  final AssetFileUpload upload;
  final ValueChanged<AssetModel> onStored;

  /// The file extension taken, e.g. `.ogg`, in lower case.
  final String extension;

  /// The asset already stored with the content of this sha1, in lower case
  /// hex, or null when there is none.
  final AssetModel? Function(String sha1)? findSame;

  /// Gets the name of a file whose content was already stored and the asset
  /// that holds it; [onStored] gets it when null.
  final void Function(String fileName, AssetModel asset)? onAlreadyStored;

  /// The assets this queue stored by the sha1 of their content, so the same
  /// file twice in a drop, or again while the list isn't loaded anew, is
  /// stored once.
  final Map<String, AssetModel> _storedByHash = {};

  /// How many keys are tried, the suggested one and its numbered variants.
  final int maxKeyTries;

  final List<AssetUpload> _uploads = [];
  bool _running = false;
  bool _disposed = false;

  /// The files not stored yet, in the order they were added.
  List<AssetUpload> get uploads => List.unmodifiable(_uploads);

  /// Whether a file is still to be stored.
  bool get busy =>
      _uploads.any((upload) => upload.stage != AssetUploadStage.failed);

  /// Queues [files], each stored under `namespace:folder/<file name>`; a
  /// file of another [extension] fails at once.
  void add(
    Iterable<PendingAssetFile> files, {
    required String? namespace,
    required String folder,
  }) {
    if (_disposed) return;
    final validNamespace = validNamespaceOr(namespace);
    final added = [
      for (final file in files)
        AssetUpload._(
          file,
          validNamespace,
          suggestAssetPath(file.name, folder: folder),
        ),
    ];
    if (added.isEmpty) return;
    for (final upload in added) {
      if (!upload.name.toLowerCase().endsWith(extension)) {
        upload._fail(AssetUploadProblem.unsupported);
      }
    }
    _uploads.addAll(added);
    notifyListeners();
    _run();
  }

  /// Tries a failed [upload] again.
  void retry(AssetUpload upload) {
    if (!upload.retryable) return;
    upload._moveTo(AssetUploadStage.waiting);
    notifyListeners();
    _run();
  }

  /// Drops a failed [upload] from the queue.
  void dismiss(AssetUpload upload) {
    if (upload.stage != AssetUploadStage.failed) return;
    _remove(upload);
  }

  void _remove(AssetUpload upload) {
    if (!_uploads.remove(upload)) return;
    notifyListeners();
    // Its card may still listen until it is gone.
    WidgetsBinding.instance.addPostFrameCallback((_) => upload.dispose());
  }

  Future<void> _run() async {
    if (_running) return;
    _running = true;
    try {
      while (!_disposed) {
        final next = _uploads
            .where((upload) => upload.stage == AssetUploadStage.waiting)
            .firstOrNull;
        if (next == null) return;
        next._moveTo(AssetUploadStage.uploading);
        final stored = await _store(next);
        if (_disposed) return;
        if (stored case (:final asset, :final existing)) {
          _remove(next);
          if (existing && onAlreadyStored != null) {
            onAlreadyStored!(next.name, asset);
          } else {
            onStored(asset);
          }
        } else {
          // Whether the queue is busy may have changed with the failure.
          notifyListeners();
        }
      }
    } finally {
      _running = false;
    }
  }

  /// Stores the file of [upload] under the first free key, or finds the
  /// asset that already holds its content; null when it fails.
  Future<({AssetModel asset, bool existing})?> _store(
    AssetUpload upload,
  ) async {
    final PickedAssetFile picked;
    try {
      picked = await upload.file.read();
    } on AssetFileTooLarge catch (error) {
      upload._fail(AssetUploadProblem.tooLarge, size: error.size);
      return null;
    } on Object {
      upload._fail(AssetUploadProblem.readFailed);
      return null;
    }
    if (picked.bytes.length > maxAssetFileBytes) {
      upload._fail(AssetUploadProblem.tooLarge, size: picked.bytes.length);
      return null;
    }
    final hash = sha1.convert(picked.bytes).toString();
    if (_storedByHash[hash] ?? findSame?.call(hash) case final same?) {
      return (asset: same, existing: true);
    }
    for (var attempt = 1; attempt <= maxKeyTries; attempt++) {
      final path = attempt == 1 ? upload.keyPath : '${upload.keyPath}_$attempt';
      try {
        final asset = await this.upload(
          key: '${upload._namespace}:$path',
          displayName: suggestAssetName(picked.name),
          fileName: picked.name,
          bytes: picked.bytes,
          onSendProgress: upload._setProgress,
        );
        _storedByHash[hash] = asset;
        return (asset: asset, existing: false);
      } on DioException catch (error) {
        if (_disposed) return null;
        final status = error.response?.statusCode;
        if (status == 409) continue;
        if (status == 413) {
          upload._fail(AssetUploadProblem.tooLarge, size: picked.bytes.length);
        } else {
          upload._fail(
            AssetUploadProblem.uploadFailed,
            message: ProblemDetail.fromDioException(error).displayMessage,
          );
        }
        return null;
      } on Object catch (error) {
        if (_disposed) return null;
        upload._fail(AssetUploadProblem.uploadFailed, message: '$error');
        return null;
      }
    }
    if (!_disposed) upload._fail(AssetUploadProblem.keyTaken);
    return null;
  }

  @override
  void dispose() {
    _disposed = true;
    for (final upload in _uploads) {
      upload.dispose();
    }
    super.dispose();
  }
}
