import 'dart:async';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_queue.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// [size] bytes starting with the name, so files of other names differ in
/// content.
Uint8List _bytes(String name, int size) =>
    Uint8List(size)..setAll(0, name.codeUnits.take(size));

PendingAssetFile _file(String name, {int size = 4}) => PendingAssetFile(
  name: name,
  read: () async => PickedAssetFile(name: name, bytes: _bytes(name, size)),
);

AssetModel _asset(String key, {String? displayName}) => AssetModel(
  id: 'id-$key',
  projectId: 'p-1',
  key: key,
  displayName: displayName ?? key,
  kind: AssetKind.SOUND,
  fileName: 'f.ogg',
  contentType: 'audio/ogg',
  size: 4,
  sha1: 'aaaa',
);

DioException _status(int status) => DioException(
  requestOptions: RequestOptions(),
  response: Response(requestOptions: RequestOptions(), statusCode: status),
  type: DioExceptionType.badResponse,
);

/// Records the keys tried; [taken] keys answer 409.
class _Backend {
  _Backend({this.taken = const {}});

  final Set<String> taken;
  final List<String> tried = [];
  final List<String> names = [];
  Completer<void>? gate;

  Future<AssetModel> upload({
    required String key,
    required String displayName,
    required String fileName,
    required List<int> bytes,
    ProgressCallback? onSendProgress,
  }) async {
    tried.add(key);
    names.add(displayName);
    await gate?.future;
    if (taken.contains(key)) throw _status(409);
    return _asset(key, displayName: displayName);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Backend backend;
  late List<AssetModel> stored;
  late AssetUploadQueue queue;

  AssetUploadQueue newQueue({int maxKeyTries = 20}) => AssetUploadQueue(
    extension: '.ogg',
    upload: backend.upload,
    onStored: stored.add,
    maxKeyTries: maxKeyTries,
  );

  void add(List<PendingAssetFile> files) =>
      queue.add(files, namespace: 'vulpes', folder: 'ui');

  /// Lets the queue run until nothing is left to await.
  Future<void> settle() => Future<void>.delayed(Duration.zero);

  setUp(() {
    backend = _Backend();
    stored = [];
    queue = newQueue();
  });

  group('the same content', () {
    final same = _asset('vulpes:ui/click');
    late List<(String, AssetModel)> known;

    setUp(() => known = []);

    AssetUploadQueue sameQueue({Set<String> hashes = const {}}) =>
        AssetUploadQueue(
          extension: '.ogg',
          upload: backend.upload,
          onStored: stored.add,
          findSame: (hash) => hashes.contains(hash) ? same : null,
          onAlreadyStored: (fileName, asset) => known.add((fileName, asset)),
        );

    test('as a stored asset is reported instead of stored', () async {
      final hash = sha1.convert(_bytes('copy.ogg', 4)).toString();
      queue = sameQueue(hashes: {hash});

      add([_file('copy.ogg')]);
      await settle();

      expect(backend.tried, isEmpty);
      expect(stored, isEmpty);
      expect(known, [('copy.ogg', same)]);
      expect(queue.uploads, isEmpty);
    });

    test('never shows while it is checked', () async {
      final hash = sha1.convert(_bytes('copy.ogg', 4)).toString();
      queue = sameQueue(hashes: {hash});
      final shown = <String>[];
      queue.addListener(
        () => shown.addAll(queue.uploads.map((upload) => upload.name)),
      );

      add([_file('copy.ogg')]);
      expect(queue.busy, isTrue, reason: 'checking still counts as busy');
      await settle();

      expect(shown, isEmpty);
      expect(queue.busy, isFalse);
      expect(known.single.$1, 'copy.ogg');
    });

    test('twice in one drop is stored once', () async {
      queue = sameQueue();

      add([
        _file('bell.ogg'),
        _file('bell copy.ogg'),
        _file('step.ogg', size: 8),
      ]);
      await pumpEventQueue();

      expect(backend.tried, ['vulpes:ui/bell', 'vulpes:ui/step']);
      expect(stored.map((asset) => asset.key), [
        'vulpes:ui/bell',
        'vulpes:ui/step',
      ]);
      expect(known.single.$1, 'bell copy.ogg');
      expect(known.single.$2.key, 'vulpes:ui/bell');
    });

    test('goes to onStored without onAlreadyStored', () async {
      queue = AssetUploadQueue(
        extension: '.ogg',
        upload: backend.upload,
        onStored: stored.add,
        findSame: (_) => same,
      );

      add([_file('copy.ogg')]);
      await settle();

      expect(backend.tried, isEmpty);
      expect(stored, [same]);
    });
  });

  test('stores each file under its suggested key and name', () async {
    add([_file('Click.ogg'), _file('step_two.ogg')]);
    await settle();

    expect(backend.tried, ['vulpes:ui/click', 'vulpes:ui/step_two']);
    expect(backend.names, ['Click', 'Step Two']);
    expect(stored.map((sound) => sound.key), [
      'vulpes:ui/click',
      'vulpes:ui/step_two',
    ]);
    expect(queue.uploads, isEmpty, reason: 'stored files leave');
  });

  test('stores a file under the next free key when its key is taken', () async {
    backend = _Backend(taken: {'vulpes:ui/click', 'vulpes:ui/click_2'});
    queue = newQueue();

    add([_file('click.ogg')]);
    await settle();

    expect(backend.tried, [
      'vulpes:ui/click',
      'vulpes:ui/click_2',
      'vulpes:ui/click_3',
    ]);
    expect(stored.single.key, 'vulpes:ui/click_3');
  });

  test('fails when every key it may try is taken', () async {
    backend = _Backend(
      taken: {'vulpes:ui/click', 'vulpes:ui/click_2', 'vulpes:ui/click_3'},
    );
    queue = newQueue(maxKeyTries: 3);

    add([_file('click.ogg')]);
    await settle();

    final upload = queue.uploads.single;
    expect(upload.stage, AssetUploadStage.failed);
    expect(upload.problem, AssetUploadProblem.keyTaken);
    expect(stored, isEmpty);
  });

  test('turns down a file other than .ogg without uploading it', () async {
    add([_file('click.wav')]);
    await settle();

    final upload = queue.uploads.single;
    expect(upload.problem, AssetUploadProblem.unsupported);
    expect(upload.retryable, isFalse);
    expect(backend.tried, isEmpty);
  });

  test('turns down a file too large to upload', () async {
    add([_file('big.ogg', size: maxAssetFileBytes + 1)]);
    await settle();

    final upload = queue.uploads.single;
    expect(upload.problem, AssetUploadProblem.tooLarge);
    expect(upload.size, maxAssetFileBytes + 1);
    expect(backend.tried, isEmpty);
  });

  test('a retry after another refusal stores the file', () async {
    var refuse = true;
    queue = AssetUploadQueue(
      extension: '.ogg',
      upload:
          ({
            required key,
            required displayName,
            required fileName,
            required bytes,
            onSendProgress,
          }) async {
            if (refuse) throw _status(500);
            return _asset(key);
          },
      onStored: stored.add,
    );

    add([_file('click.ogg')]);
    await settle();
    final upload = queue.uploads.single;
    expect(upload.problem, AssetUploadProblem.uploadFailed);
    expect(upload.retryable, isTrue);

    refuse = false;
    queue.retry(upload);
    await settle();

    expect(stored.single.key, 'vulpes:ui/click');
    expect(queue.uploads, isEmpty);
  });

  test('uploads one file after the other and is busy meanwhile', () async {
    backend.gate = Completer<void>();

    add([_file('a.ogg'), _file('b.ogg')]);
    await settle();

    expect(backend.tried, ['vulpes:ui/a']);
    expect(queue.busy, isTrue);
    expect(queue.uploads.map((upload) => upload.stage), [
      AssetUploadStage.uploading,
      AssetUploadStage.waiting,
    ]);

    backend.gate!.complete();
    await settle();

    expect(backend.tried, ['vulpes:ui/a', 'vulpes:ui/b']);
    expect(queue.busy, isFalse);
  });

  test(
    'a failed file neither keeps it busy nor stays once dismissed',
    () async {
      add([_file('click.wav')]);
      await settle();

      expect(queue.busy, isFalse);
      queue.dismiss(queue.uploads.single);

      expect(queue.uploads, isEmpty);
    },
  );
}
