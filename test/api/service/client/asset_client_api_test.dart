import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/api_client.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/api/service/client/asset_client_api.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../../../support/fake_http_client_adapter.dart';
import '../../../support/recording_http_client_adapter.dart';

Map<String, dynamic> _assetJson({String id = 'a-1', String kind = 'MODEL'}) => {
  'id': id,
  'projectId': 'p-1',
  'key': 'vulpes:item/ruby',
  'displayName': 'Ruby',
  'kind': kind,
  'fileName': 'ruby.json',
  'contentType': 'application/json',
  'size': 512,
  'sha1': 'bbbb',
  'derivedAssetIds': <String>[],
};

void main() {
  late ApiClient apiClient;
  late AssetClientApi assetApi;

  setUp(() {
    apiClient = ApiClient('http://backend.test/api');
    assetApi = AssetClientApi(apiClient: apiClient);
  });

  group('getPage', () {
    test('GETs the project asset collection with zero-based paging', () async {
      final adapter = RecordingHttpClientAdapter({
        'items': [_assetJson()],
        'totalItems': 1,
        'totalPages': 1,
        'currentPage': 0,
        'pageSize': 50,
      });
      apiClient.dio.httpClientAdapter = adapter;

      final result = await assetApi.getPage('p-1');

      expect(adapter.lastRequest!.method, 'GET');
      expect(adapter.lastRequest!.uri.path, '/api/project/p-1/asset/');
      expect(adapter.lastRequest!.uri.queryParameters, {
        'page': '0',
        'size': '50',
      });
      expect(result.items.single.key, 'vulpes:item/ruby');
    });

    test('sends the kind as a query parameter when given', () async {
      final adapter = RecordingHttpClientAdapter({
        'items': <Object>[],
        'totalItems': 0,
        'totalPages': 0,
        'currentPage': 2,
        'pageSize': 20,
      });
      apiClient.dio.httpClientAdapter = adapter;

      await assetApi.getPage(
        'p-1',
        kind: AssetKind.BBMODEL,
        page: 2,
        size: 20,
      );

      expect(adapter.lastRequest!.uri.queryParameters, {
        'kind': 'BBMODEL',
        'page': '2',
        'size': '20',
      });
    });
  });

  group('getAll', () {
    /// A page of the three pages of [kind], with one asset each
    ResponseBody page(int index) => FakeHttpClientAdapter.response({
      'items': [_assetJson(id: 'a-$index')],
      'totalItems': 3,
      'totalPages': 3,
      'currentPage': index,
      'pageSize': 200,
    });

    test('loads every page of the kind in pages of 200', () async {
      final requests = <RequestOptions>[];
      apiClient.dio.httpClientAdapter = FakeHttpClientAdapter((options) {
        requests.add(options);
        return page(int.parse(options.uri.queryParameters['page']!));
      });

      final assets = await assetApi.getAll('p-1', kind: AssetKind.MODEL);

      expect(assets.map((asset) => asset.id), ['a-0', 'a-1', 'a-2']);
      expect(requests.map((request) => request.uri.queryParameters), [
        {'kind': 'MODEL', 'page': '0', 'size': '200'},
        {'kind': 'MODEL', 'page': '1', 'size': '200'},
        {'kind': 'MODEL', 'page': '2', 'size': '200'},
      ]);
    });

    test('asks for the pages after the first at once', () async {
      final adapter = _HoldingAdapter(page);
      apiClient.dio.httpClientAdapter = adapter;

      final assets = assetApi.getAll('p-1', kind: AssetKind.MODEL);
      await pumpEventQueue();

      // The later pages are all asked for while none of them answered
      expect(adapter.asked, [0, 1, 2]);
      adapter.answerHeld();
      expect((await assets).map((asset) => asset.id), ['a-0', 'a-1', 'a-2']);
    });
  });

  group('upload', () {
    test('POSTs a multipart form with the key, the name and the named file', () async {
      final adapter = RecordingHttpClientAdapter(_assetJson(id: 'new'));
      apiClient.dio.httpClientAdapter = adapter;

      final result = await assetApi.upload(
        'p-1',
        key: 'vulpes:item/ruby',
        displayName: 'Ruby',
        fileName: 'ruby.json',
        bytes: '{}'.codeUnits,
      );

      expect(adapter.lastRequest!.method, 'POST');
      expect(adapter.lastRequest!.uri.path, '/api/project/p-1/asset');
      final form = adapter.lastRequest!.data as FormData;
      expect(Map.fromEntries(form.fields), {
        'key': 'vulpes:item/ruby',
        'displayName': 'Ruby',
      });
      final file = form.files.single;
      expect(file.key, 'file');
      expect(file.value.filename, 'ruby.json');
      expect(file.value.length, 2);
      expect(result.id, 'new');
    });
  });

  group('content', () {
    test('GETs the bytes of the asset', () async {
      final adapter = FakeHttpClientAdapter(
        (_) => ResponseBody.fromBytes(
          Uint8List.fromList([137, 80, 78, 71]),
          200,
        ),
      );
      apiClient.dio.httpClientAdapter = adapter;

      final bytes = await assetApi.content('p-1', 'a-1');

      expect(bytes, [137, 80, 78, 71]);
    });

    test('requests the content path of the asset', () async {
      final recorder = _RecordingBytesAdapter();
      apiClient.dio.httpClientAdapter = recorder;

      await assetApi.content('p-1', 'a-1');

      expect(recorder.lastRequest!.method, 'GET');
      expect(recorder.lastRequest!.uri.path, '/api/project/p-1/asset/a-1/content');
      expect(recorder.lastRequest!.responseType, ResponseType.bytes);
    });
  });

  group('replaceContent', () {
    test(
      'POSTs the file to the content path with the sha1 as If-Match',
      () async {
        final adapter = RecordingHttpClientAdapter(_assetJson());
        apiClient.dio.httpClientAdapter = adapter;
        final asset = AssetModel.fromJson(_assetJson());

        await assetApi.replaceContent(
          asset,
          fileName: 'ruby.json',
          bytes: [1, 2, 3],
        );

        final request = adapter.lastRequest!;
        expect(request.method, 'POST');
        expect(request.uri.path, '/api/project/p-1/asset/a-1/content');
        expect(request.headers['If-Match'], '"bbbb"');
        expect(
          (request.data as FormData).files.single.value.filename,
          'ruby.json',
        );
      },
    );
  });

  group('updateComment', () {
    test('PATCHes the asset with its notes', () async {
      final adapter = RecordingHttpClientAdapter(_assetJson());
      apiClient.dio.httpClientAdapter = adapter;

      await assetApi.updateComment(
        AssetModel.fromJson(_assetJson()),
        'Glows at night',
      );

      final request = adapter.lastRequest!;
      expect(request.method, 'PATCH');
      expect(request.uri.path, '/api/project/p-1/asset/a-1');
      expect(request.data, {'comment': 'Glows at night'});
    });
  });

  group('revisions', () {
    test('GETs the revisions of the asset with zero-based paging', () async {
      final adapter = RecordingHttpClientAdapter({
        'items': [
          {
            'id': 'r-2',
            'number': 2,
            'sha1': 'bbbb',
            'size': 512,
            'current': true,
          },
          {'id': 'r-1', 'number': 1, 'sha1': 'aaaa', 'size': 256},
        ],
        'totalItems': 2,
        'totalPages': 1,
        'currentPage': 0,
        'pageSize': 50,
      });
      apiClient.dio.httpClientAdapter = adapter;

      final result = await assetApi.revisions(
        AssetModel.fromJson(_assetJson()),
      );

      expect(adapter.lastRequest!.method, 'GET');
      expect(
        adapter.lastRequest!.uri.path,
        '/api/project/p-1/asset/a-1/revision',
      );
      expect(adapter.lastRequest!.uri.queryParameters, {
        'page': '0',
        'size': '50',
      });
      expect(result.items.map((r) => r.number), [2, 1]);
      expect(result.items.first.current, isTrue);
    });

    test('GETs the bytes of one revision', () async {
      RequestOptions? request;
      apiClient.dio.httpClientAdapter = FakeHttpClientAdapter((options) {
        request = options;
        return ResponseBody.fromBytes(Uint8List.fromList([1, 2]), 200);
      });

      final bytes = await assetApi.revisionContent(
        AssetModel.fromJson(_assetJson()),
        'r-1',
      );

      expect(bytes, [1, 2]);
      expect(
        request!.uri.path,
        '/api/project/p-1/asset/a-1/revision/r-1/content',
      );
      expect(request!.responseType, ResponseType.bytes);
    });

    test('restores a revision with the sha1 as If-Match', () async {
      final adapter = RecordingHttpClientAdapter(_assetJson());
      apiClient.dio.httpClientAdapter = adapter;

      final restored = await assetApi.restoreRevision(
        AssetModel.fromJson(_assetJson()),
        'r-1',
      );

      final request = adapter.lastRequest!;
      expect(request.method, 'POST');
      expect(
        request.uri.path,
        '/api/project/p-1/asset/a-1/revision/r-1/restore',
      );
      expect(request.headers['If-Match'], '"bbbb"');
      expect(restored.id, 'a-1');
    });
  });

  group('delete', () {
    test('DELETEs the asset by its id', () async {
      final adapter = RecordingHttpClientAdapter(_assetJson(kind: 'TEXTURE'));
      apiClient.dio.httpClientAdapter = adapter;

      final result = await assetApi.delete('p-1', 'a-1');

      expect(adapter.lastRequest!.method, 'DELETE');
      expect(
        adapter.lastRequest!.uri.path,
        '/api/project/p-1/asset/delete/a-1',
      );
      expect(result.id, 'a-1');
      expect(result.kind, AssetKind.TEXTURE);
    });
  });

  group('errors', () {
    test('a 409 on upload surfaces as a ProblemDetail with code and field', () async {
      apiClient.dio.httpClientAdapter = FakeHttpClientAdapter.json(
        {
          'title': 'Conflict',
          'status': 409,
          'detail': 'The key is already in use.',
          'code': 'CONFLICT',
          'errors': [
            {
              'field': 'key',
              'code': 'ASSET_KEY_CONFLICT',
              'message': 'Key is already in use',
            },
          ],
        },
        statusCode: 409,
      );

      DioException? error;
      try {
        await assetApi.upload(
          'p-1',
          key: 'vulpes:item/ruby',
          displayName: 'Ruby',
          fileName: 'ruby.json',
          bytes: const [1],
        );
      } on DioException catch (e) {
        error = e;
      }

      expect(error, isNotNull, reason: 'a 409 must throw');
      final problem = ProblemDetail.fromDioException(error!);
      expect(problem.status, 409);
      expect(problem.code, 'CONFLICT');
      expect(problem.errors.single.field, 'key');
      expect(problem.errors.single.code, 'ASSET_KEY_CONFLICT');
    });
  });
}

/// Answers every request with an empty bytes body and remembers the request.
class _RecordingBytesAdapter extends FakeHttpClientAdapter {
  _RecordingBytesAdapter()
    : super((_) => ResponseBody.fromBytes(Uint8List(0), 200));

  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    lastRequest = options;
    return super.fetch(options, requestStream, cancelFuture);
  }
}

/// Answers the first page at once and holds back the later ones until
/// [answerHeld], to see which pages are asked for meanwhile
class _HoldingAdapter implements HttpClientAdapter {
  _HoldingAdapter(this._page);

  final ResponseBody Function(int index) _page;
  final List<int> asked = [];
  final List<(int, Completer<ResponseBody>)> _held = [];

  void answerHeld() {
    for (final (index, completer) in _held) {
      completer.complete(_page(index));
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    final index = int.parse(options.uri.queryParameters['page']!);
    asked.add(index);
    if (index == 0) return Future.value(_page(index));
    final completer = Completer<ResponseBody>();
    _held.add((index, completer));
    return completer.future;
  }

  @override
  void close({bool force = false}) {}
}
