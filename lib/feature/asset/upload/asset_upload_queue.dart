import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/feature/asset/picker/asset_key.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/util/hash/sha1_hex.dart';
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

  /// The file as read while it was checked, so it is read only once.
  PickedAssetFile? _picked;

  /// The sha1 of the content, in lower case hex, once it was read.
  String? _hash;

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
/// numbered key, e.g. `ui/click_2`. Every file is read and checked before
/// it shows: one whose content is already stored, found by [findSame] or
/// stored by this queue, or that comes twice in a drop, is not stored
/// again and never shows; the asset holding it goes to [onAlreadyStored].
/// Notifies when an upload shows or leaves; each [AssetUpload] notifies
/// about its own progress.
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

  /// The files not read and checked yet, not shown meanwhile.
  final List<AssetUpload> _checking = [];

  /// The names of the files that wait for a shown upload of the same
  /// content, by its sha1, told once it is stored.
  final Map<String, List<String>> _followers = {};
  bool _running = false;
  bool _checkRunning = false;
  bool _disposed = false;

  /// The files to store and the failed ones, in the order they were added;
  /// a file still being checked isn't among them.
  List<AssetUpload> get uploads => List.unmodifiable(_uploads);

  /// Whether a file is still to be checked or stored.
  bool get busy =>
      _checking.isNotEmpty ||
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
      if (upload.name.toLowerCase().endsWith(extension)) {
        _checking.add(upload);
      } else {
        upload._fail(AssetUploadProblem.unsupported);
        _uploads.add(upload);
      }
    }
    notifyListeners();
    _check();
  }

  /// Reads the files of [_checking] one after another and shows those to
  /// store, or that failed; the others go to [onAlreadyStored].
  Future<void> _check() async {
    if (_checkRunning) return;
    _checkRunning = true;
    try {
      while (!_disposed && _checking.isNotEmpty) {
        final upload = _checking.first;
        final known = await _read(upload);
        if (_disposed) return;
        _checking.remove(upload);
        final hash = upload._hash;
        if (known != null) {
          upload.dispose();
          _tellAlreadyStored(upload.name, known);
        } else if (hash != null && _waitsToBeStored(hash)) {
          // Told once the shown one of the same content is stored.
          (_followers[hash] ??= []).add(upload.name);
          upload.dispose();
        } else {
          _uploads.add(upload);
          _run();
        }
        notifyListeners();
      }
    } finally {
      _checkRunning = false;
    }
  }

  /// Whether a shown upload has the content of [hash] and isn't stored yet.
  bool _waitsToBeStored(String hash) =>
      _uploads.any((upload) => upload._hash == hash);

  /// Reads [upload] and returns the asset already holding its content, or
  /// null when it is to be stored or failed.
  Future<AssetModel?> _read(AssetUpload upload) async {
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
    final hash = await sha1Hex(picked.bytes);
    upload
      .._picked = picked
      .._hash = hash;
    return _storedByHash[hash] ?? findSame?.call(hash);
  }

  void _tellAlreadyStored(String fileName, AssetModel asset) {
    if (onAlreadyStored case final tell?) {
      tell(fileName, asset);
    } else {
      onStored(asset);
    }
  }

  /// Tries a failed [upload] again.
  void retry(AssetUpload upload) {
    if (!upload.retryable) return;
    upload._moveTo(AssetUploadStage.waiting);
    notifyListeners();
    _run();
  }

  /// Drops a failed [upload] from the queue, and the files of the same
  /// content waiting for it.
  void dismiss(AssetUpload upload) {
    if (upload.stage != AssetUploadStage.failed) return;
    if (upload._hash case final hash?) _followers.remove(hash);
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
          if (existing) {
            _tellAlreadyStored(next.name, asset);
          } else {
            onStored(asset);
          }
          for (final name in _followers.remove(next._hash) ?? const []) {
            _tellAlreadyStored(name, asset);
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
  /// asset that already holds its content, e.g. stored since a failed read
  /// is tried again; null when it fails.
  Future<({AssetModel asset, bool existing})?> _store(
    AssetUpload upload,
  ) async {
    if (upload._picked == null) {
      final known = await _read(upload);
      if (known != null) return (asset: known, existing: true);
    }
    final picked = upload._picked;
    final hash = upload._hash;
    if (picked == null || hash == null) return null;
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
    for (final upload in [..._uploads, ..._checking]) {
      upload.dispose();
    }
    super.dispose();
  }
}
