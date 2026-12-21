import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/actions/project/project_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

import 'fake_http_client_adapter.dart';
import 'recording_http_client_adapter.dart';

/// Tests what the list actions of every model kind share: loading the list,
/// adding to it, removing from it and copying into it.
///
/// [kind] is the kind under test and [model] builds one of its models. A kind
/// that can't be copied passes [copies] false; its copy tests are left out.
void listActionTests<T extends ProjectContent<T>>({
  required ModelKind<T> kind,
  required T Function(String id, {String? projectId}) model,
  bool copies = true,
}) {
  PaginatedResult<T> listOf(AppState state) => kind.of(state);
  AppState withList(AppState state, PaginatedResult<T> list) =>
      kind.withList(state, list);
  bool isLoadingMore(Store<AppState> store) =>
      store.isWaiting(LoadMoreListAction<T>);
  T? selectedOf(AppState state) => kind.selectedOf(state);
  AppState withSelected(AppState state, T model) =>
      kind.withSelected(state, model);
  ReduxAction<AppState> init() => InitListAction(kind);
  ReduxAction<AppState> loadMore() => LoadMoreListAction(kind);
  ReduxAction<AppState> refresh() => RefreshListAction(kind);
  ReduxAction<AppState> add(T model) => AddModelAction(kind, model);
  ReduxAction<AppState> remove(T model) => RemoveModelAction(kind, model);
  final ReduxAction<AppState> Function(T model, CopyModelResult result)? copy =
      copies ? (model, result) => CopyModelsAction(kind, model, result) : null;

  /// Answers every request with [json]. All model APIs share one client.
  void respond(Object json) {
    ApiService().itemApi.apiClient.dio.httpClientAdapter =
        FakeHttpClientAdapter.json(json);
  }

  Map<String, Object?> json(String id, {String? projectId}) => {
    'id': id,
    'uiName': id,
    'projectId': ?projectId,
  };

  /// A store whose list holds [items] as the loaded part of [totalPages]
  /// pages of [pageSize].
  Store<AppState> storeWith(
    List<T> items, {
    int? totalItems,
    int totalPages = 1,
    int currentPage = 1,
    int pageSize = 10,
    Project? project,
  }) => Store<AppState>(
    initialState: withList(
      AppState(selectedProject: project),
      PaginatedResult<T>(
        items: items,
        totalItems: totalItems ?? items.length,
        totalPages: totalPages,
        currentPage: currentPage,
        pageSize: pageSize,
      ),
    ),
  );

  const project = Project(id: 'p1', displayName: 'P1', key: 'p1');
  const other = Project(id: 'p2', displayName: 'P2', key: 'p2');

  /// The page [currentPage] of three pages of two.
  Map<String, Object?> page(int currentPage) => {
    'items': [json('page$currentPage-0'), json('page$currentPage-1')],
    'totalItems': 6,
    'totalPages': 3,
    'currentPage': currentPage,
    'pageSize': 2,
  };

  /// Answers the next request with [json], after opening [other] in [store]
  /// as if the user switched projects while the request was underway.
  void respondAfterSwitch(Store<AppState> store, Object json) {
    ApiService().itemApi.apiClient.dio.httpClientAdapter =
        FakeHttpClientAdapter((options) {
          store.dispatchSync(SelectProjectAction(other));
          return FakeHttpClientAdapter.response(json);
        });
  }

  /// Answers every request with a 503 and the backend's reason.
  void failWithReason() {
    ApiService().itemApi.apiClient.dio.httpClientAdapter =
        FakeHttpClientAdapter.json({
          'title': 'Service Unavailable',
          'status': 503,
          'detail': 'The database is down',
        }, statusCode: 503);
  }

  /// Expects [action], dispatched to [store], to have failed with the
  /// backend's reason, without throwing and without asking for a dialog.
  Future<void> expectFailedWithReason(
    Store<AppState> store,
    ReduxAction<AppState> action,
  ) async {
    await store.dispatchAndWait(action);
    expect(store.isFailed(action.runtimeType), isTrue);
    expect(
      store.exceptionFor(action.runtimeType)?.message,
      'The database is down',
    );
    expect(store.errors, isEmpty, reason: 'no dialog is asked for');
  }

  group('${init().runtimeType}', () {
    test('loads the first page when the list is empty', () async {
      final store = storeWith(const [], totalPages: 0, pageSize: 0);
      respond(page(1));

      await store.dispatchAndWait(init());

      expect(listOf(store.state).items.map((m) => m.id), [
        'page1-0',
        'page1-1',
      ]);
    });

    test('does nothing when a page is already loaded, instead of loading '
        'the next one each time the overview opens', () async {
      final loaded = [model('page1-0'), model('page1-1')];
      final store = storeWith(
        loaded,
        totalItems: 6,
        totalPages: 3,
        pageSize: 2,
      );
      var requests = 0;
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            requests++;
            return FakeHttpClientAdapter.response(page(2));
          });
      final before = store.state;

      await store.dispatchAndWait(init());

      expect(requests, 0);
      expect(identical(store.state, before), isTrue);
    });

    test('counts a failed first page as failed instead of throwing, with '
        "the backend's reason", () async {
      final store = storeWith(const [], totalPages: 0, pageSize: 0);
      failWithReason();

      await expectFailedWithReason(store, init());
    });

    test('drops the first page when the project changes while it '
        'loads', () async {
      final store = storeWith(
        const [],
        totalPages: 0,
        pageSize: 0,
        project: project,
      );
      respondAfterSwitch(store, page(1));

      await store.dispatchAndWait(init());

      expect(store.state.selectedProject, other);
      expect(listOf(store.state).items, isEmpty);
    });
  });

  group('${loadMore().runtimeType}', () {
    test('counts a failed next page as failed and keeps the loaded ones', () async {
      final store = storeWith(
        [model('a'), model('b')],
        totalItems: 6,
        totalPages: 3,
        pageSize: 2,
      );
      final before = listOf(store.state);
      failWithReason();

      await expectFailedWithReason(store, loadMore());

      expect(identical(listOf(store.state), before), isTrue);
    });

    test('is done loading after the next page, so the '
        'page after it loads too (regression)', () async {
      final store = storeWith(
        [model('page1-0'), model('page1-1')],
        totalItems: 6,
        totalPages: 3,
        pageSize: 2,
      );

      respond(page(2));
      await store.dispatchAndWait(loadMore());
      expect(isLoadingMore(store), isFalse);

      respond(page(3));
      await store.dispatchAndWait(loadMore());
      expect(isLoadingMore(store), isFalse);
      expect(listOf(store.state).items.map((m) => m.id), [
        'page1-0',
        'page1-1',
        'page2-0',
        'page2-1',
        'page3-0',
        'page3-1',
      ]);
    });

    test('loads the next page in the size of the loaded pages', () async {
      final store = storeWith(
        [model('page1-0'), model('page1-1')],
        totalItems: 6,
        totalPages: 3,
        pageSize: 2,
      );
      String? size;
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            size = options.uri.queryParameters['size'];
            return FakeHttpClientAdapter.response(page(2));
          });

      await store.dispatchAndWait(loadMore());

      expect(size, '2');
    });

    test('drops the next page when the project changes while it '
        'loads', () async {
      final store = storeWith(
        [model('page1-0'), model('page1-1')],
        totalItems: 6,
        totalPages: 3,
        pageSize: 2,
        project: project,
      );
      respondAfterSwitch(store, page(2));

      await store.dispatchAndWait(loadMore());

      expect(store.state.selectedProject, other);
      expect(listOf(store.state).items, isEmpty);
      expect(isLoadingMore(store), isFalse);
    });
  });

  group('${refresh().runtimeType}', () {
    test('counts a failed refresh as failed and keeps the shown list', () async {
      final store = storeWith([model('a'), model('b')]);
      final before = listOf(store.state);
      failWithReason();

      await expectFailedWithReason(store, refresh());

      expect(identical(listOf(store.state), before), isTrue);
    });

    test('always refetches page 1 and replaces the list, even when more '
        'pages were already loaded', () async {
      final store = storeWith(
        [for (var i = 0; i < 4; i++) model('stale-$i')],
        totalPages: 2,
        currentPage: 2,
        pageSize: 2,
      );
      respond({
        'items': [json('fresh-0')],
        'totalItems': 1,
        'totalPages': 1,
        'currentPage': 1,
        'pageSize': 2,
      });

      await store.dispatchAndWait(refresh());

      expect(listOf(store.state).items.map((e) => e.id), ['fresh-0']);
      expect(listOf(store.state).currentPage, 1);
    });

    test('drops the refetched page when the project changes while it '
        'loads', () async {
      final store = storeWith(
        [model('stale-0')],
        project: project,
      );
      respondAfterSwitch(store, page(1));

      await store.dispatchAndWait(refresh());

      expect(store.state.selectedProject, other);
      expect(listOf(store.state).items, isEmpty);
    });
  });

  group('${add(model('x')).runtimeType}', () {
    test('increments totalItems by one instead of falling back to the '
        'loaded-page count', () async {
      // Only one page (of several) is loaded locally, but the backend
      // knows the real total across all pages.
      final store = storeWith(
        [model('existing-0'), model('existing-1')],
        totalItems: 20,
        totalPages: 10,
        pageSize: 2,
      );
      respond(json('new-id'));

      await store.dispatchAndWait(add(model('new-id')));

      expect(listOf(store.state).totalItems, 21);
      expect(listOf(store.state).items.last.id, 'new-id');
    });
  });

  group('${remove(model('x')).runtimeType}', () {
    test('decrements totalItems by one', () async {
      final existing = model('rm-id');
      final store = storeWith(
        [existing],
        totalItems: 20,
        totalPages: 10,
        pageSize: 2,
      );
      respond(json('rm-id'));

      await store.dispatchAndWait(remove(existing));

      expect(listOf(store.state).totalItems, 19);
      expect(listOf(store.state).items, isEmpty);
    });

    /// Answers the delete with the deleted model, and a page request with
    /// [reloadedPage] or, without it, with a 503
    List<String> respondToRemoval(String id, {Object? reloadedPage}) {
      final List<String> requests = [];
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            requests.add('${options.method} ${options.uri}');
            if (options.uri.path.contains('/delete/')) {
              return FakeHttpClientAdapter.response(json(id));
            }
            return reloadedPage == null
                ? FakeHttpClientAdapter.response(const {}, statusCode: 503)
                : FakeHttpClientAdapter.response(reloadedPage);
          });
      return requests;
    }

    test('brings in the entry that moved up onto the loaded page, which '
        'loading more would skip', () async {
      final store = storeWith(
        [model('page1-0'), model('page1-1')],
        totalItems: 6,
        totalPages: 3,
        pageSize: 2,
      );
      final requests = respondToRemoval(
        'page1-0',
        reloadedPage: {
          'items': [json('page1-1'), json('page2-0')],
          'totalItems': 5,
          'totalPages': 3,
          'currentPage': 1,
          'pageSize': 2,
        },
      );

      await store.dispatchAndWait(remove(model('page1-0')));

      expect(requests.last, contains('page=0'));
      expect(listOf(store.state).items.map((m) => m.id), [
        'page1-1',
        'page2-0',
      ]);
      expect(listOf(store.state).totalItems, 5);
      expect(listOf(store.state).currentPage, 1);
    });

    test('asks for no page again when every page is loaded', () async {
      final store = storeWith([model('a'), model('b')]);
      final requests = respondToRemoval('a');

      await store.dispatchAndWait(remove(model('a')));

      expect(requests, hasLength(1));
      expect(listOf(store.state).items.map((m) => m.id), ['b']);
    });

    // Either way the removal itself worked
    for (final (reason, reloadedPage) in [
      ('fails', null),
      ('is unreadable', const ['not', 'a', 'page']),
    ]) {
      test('keeps the removal when asking for the page again '
          '$reason', () async {
        final store = storeWith(
          [model('page1-0'), model('page1-1')],
          totalItems: 6,
          totalPages: 3,
          pageSize: 2,
        );
        respondToRemoval('page1-0', reloadedPage: reloadedPage);

        await store.dispatchAndWait(remove(model('page1-0')));

        expect(listOf(store.state).items.map((m) => m.id), ['page1-1']);
        expect(listOf(store.state).totalItems, 5);
        expect(store.isFailed(remove(model('x')).runtimeType), isFalse);
      });
    }

    test('removes the entry by its id, even when the given model differs '
        'from it (regression)', () async {
      // The detail page passes its selection, which may hold unsaved edits
      // or relationships the list entry lacks.
      final store = storeWith([model('keep'), model('rm-id')]);
      respond(json('rm-id'));

      await store.dispatchAndWait(remove(model('rm-id', projectId: 'edited')));

      expect(listOf(store.state).items.map((m) => m.id), ['keep']);
    });

    test('keeps the selection, which the detail page still reads during '
        'its exit transition (regression)', () async {
      final existing = model('rm-id');
      final store = Store<AppState>(
        initialState: withSelected(
          storeWith([existing]).state,
          existing,
        ),
      );
      respond(json('rm-id'));

      await store.dispatchAndWait(remove(existing));

      expect(selectedOf(store.state), existing);
    });

    test('deletes a model without a project below the open project, not '
        'at the route without the project prefix', () async {
      final existing = model('rm-id');
      final store = storeWith([existing], project: project);
      final adapter = RecordingHttpClientAdapter(json('rm-id'));
      ApiService().itemApi.apiClient.dio.httpClientAdapter = adapter;

      await store.dispatchAndWait(remove(existing));

      expect(adapter.lastRequest!.uri.path, contains('/project/p1/'));
      expect(adapter.lastRequest!.uri.path, endsWith('/delete/rm-id'));
    });
  });

  if (copy == null) return;

  group(
    '${copy(model('x'), const CopyModelResult(targetProject: project, name: 'x', key: 'x')).runtimeType}',
    () {
      test('appends a copy into the open project', () async {
        final source = model('source', projectId: 'p1');
        final store = storeWith([source], project: project);
        respond(json('copy', projectId: 'p1'));

        await store.dispatchAndWait(
          copy(
            source,
            const CopyModelResult(
              targetProject: project,
              name: 'Copy',
              key: 'copy',
            ),
          ),
        );

        expect(listOf(store.state).items.map((m) => m.id), ['source', 'copy']);
        expect(listOf(store.state).totalItems, 2);
      });

      test('leaves the state alone for a copy into another project', () async {
        final source = model('source', projectId: 'p1');
        final store = storeWith([source], project: project);
        final before = store.state;
        respond(json('copy', projectId: 'p2'));

        await store.dispatchAndWait(
          copy(
            source,
            const CopyModelResult(
              targetProject: other,
              name: 'Copy',
              key: 'copy',
            ),
          ),
        );

        expect(store.state, before);
      });
    },
  );
}
