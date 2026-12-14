import 'dart:convert';

import 'package:async_redux/async_redux.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/base_api.dart';
import 'package:stelaris/api/state/actions/item_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../../../support/fake_http_client_adapter.dart';
import '../../../support/list_actions.dart';

import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/model_kinds.dart';

void main() {
  listActionTests<ItemModel>(
    model: (id, {projectId}) =>
        ItemModel(uiName: id, id: id, projectId: projectId),
    listOf: (state) => state.items,
    withList: (state, list) => state.copyWith(items: list),
    isLoadingMore: (store) => store.isWaiting(LoadMoreListAction<ItemModel>),
    selectedOf: (state) => state.selectedItem,
    withSelected: (state, model) => state.copyWith(selectedItem: model),
    init: () => InitListAction(itemKind),
    loadMore: () => LoadMoreListAction(itemKind),
    refresh: () => RefreshListAction(itemKind),
    add: (model) => AddModelAction(itemKind, model),
    remove: (model) => RemoveModelAction(itemKind, model),
    copy: (source, result) => CopyModelsAction(itemKind, source, result),
  );

  group('LoadMoreListAction<ItemModel>', () {
    test('is waited for while the next page loads, and another one '
        'dispatched meanwhile is dropped', () async {
      final store = Store<AppState>(
        initialState: const AppState(
          items: PaginatedResult(
            items: [ItemModel(uiName: 'first', id: 'first')],
            totalItems: 2,
            totalPages: 2,
            currentPage: 1,
            pageSize: 1,
          ),
        ),
      );
      var requests = 0;
      bool? waiting;
      ApiService()
          .itemApi
          .apiClient
          .dio
          .httpClientAdapter = FakeHttpClientAdapter((options) {
        requests++;
        waiting = store.isWaiting(LoadMoreListAction<ItemModel>);
        store.dispatch(LoadMoreListAction(itemKind));
        return FakeHttpClientAdapter.response({
          'items': [const ItemModel(uiName: 'second', id: 'second').toJson()],
          'totalItems': 2,
          'totalPages': 2,
          'currentPage': 2,
          'pageSize': 1,
        });
      });

      await store.dispatchAndWait(LoadMoreListAction(itemKind));

      expect(waiting, isTrue);
      expect(requests, 1);
      expect(store.isWaiting(LoadMoreListAction<ItemModel>), isFalse);
      expect(store.state.items.items.map((item) => item.id), [
        'first',
        'second',
      ]);
    });
  });

  group('AddModelAction<ItemModel>', () {
    test('selects the added item', () async {
      final store = Store<AppState>(initialState: const AppState());
      const added = ItemModel(uiName: 'new-item', id: 'new-id');
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json(added.toJson());

      await store.dispatchAndWait(AddModelAction(itemKind, added));

      expect(store.state.selectedItem?.id, 'new-id');
    });

    test('drops the components loaded for the previous selection', () async {
      const previous = ItemModel(uiName: 'old-item', id: 'old-id');
      final store = Store<AppState>(
        initialState: const AppState(
          selectedItem: previous,
          selectedItemComponents: [
            ItemComponentDto(
              id: 'c1',
              componentKey: 'minecraft:glider',
              value: <String, Object?>{},
            ),
          ],
        ),
      );
      const added = ItemModel(uiName: 'new-item', id: 'new-id');
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json(added.toJson());

      await store.dispatchAndWait(AddModelAction(itemKind, added));

      expect(store.state.selectedItemComponents, isEmpty);
    });

    test('automatically assigns selectedProject.id to added item if projectId is null', () async {
      const selectedProject = Project(
        id: 'proj-xyz',
        displayName: 'Test Proj',
        key: 'PROJ_XYZ',
      );

      final store = Store<AppState>(
        initialState: const AppState(selectedProject: selectedProject),
      );

      Map<String, dynamic>? sentBody;
      (ApiService().itemApi as BaseApi<ItemModel>)
          .apiClient
          .dio
          .httpClientAdapter = FakeHttpClientAdapter((options) {
        sentBody = options.data as Map<String, dynamic>?;
        return ResponseBody.fromString(
          jsonEncode({
            'id': 'created-1',
            'uiName': 'My Sword',
            'projectId': 'proj-xyz',
          }),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      const newItem = ItemModel(uiName: 'My Sword');
      await store.dispatchAndWait(AddModelAction(itemKind, newItem));

      expect(sentBody?['projectId'], 'proj-xyz');
      expect(store.state.items.items.last.projectId, 'proj-xyz');
    });
  });

  // The backend's update response never carries relationships (they have
  // their own endpoints) — saving the form must not wipe them locally.
  group('ModelDatabaseUpdate<ItemModel> relationships', () {
    test('keeps the loaded lore, enchantments and flags in the selection, '
        'the list gets the saved state only', () async {
      const lore = PaginatedResult<ItemLoreDto>(
        items: [ItemLoreDto(id: 'l1', text: 'Line', orderIndex: 0)],
        totalItems: 1,
        totalPages: 1,
        currentPage: 1,
        pageSize: 10,
      );
      const enchantments = PaginatedResult<ItemEnchantmentDto>(
        items: [ItemEnchantmentDto(id: 'e1', name: 'sharpness', level: 2)],
        totalItems: 1,
        totalPages: 1,
        currentPage: 1,
        pageSize: 10,
      );
      const saved = ItemModel(
        id: 'item-1',
        uiName: 'Sword',
        lore: lore,
        enchantments: enchantments,
      );
      final store = Store<AppState>(
        initialState: const AppState().copyWith(
          selectedItem: saved.copyWith(comment: 'Sharp'),
          items: const PaginatedResult<ItemModel>(
            items: [saved],
            totalItems: 1,
            totalPages: 1,
            currentPage: 1,
            pageSize: 10,
          ),
        ),
      );

      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json({
            'id': 'item-1',
            'uiName': 'Sword',
            'comment': 'Sharp',
          });

      await store.dispatchAndWait(ModelDatabaseUpdate(itemKind));

      final selected = store.state.selectedItem!;
      expect(selected.comment, 'Sharp');
      expect(selected.lore, lore);
      expect(selected.enchantments, enchantments);

      // Relationships only live in the selection; the list holds what the
      // server returns, like a fresh list fetch would.
      final listed = store.state.items.items.single;
      expect(listed.comment, 'Sharp');
      expect(listed.lore.items, isEmpty);
      expect(listed.enchantments.items, isEmpty);
    });
  });

  group('ModelNotesUpdateAction<ItemModel>', () {
    test('replaces the list entry and only patches the notes into a '
        'selection of the same item', () async {
      const listed = ItemModel(id: 'item-1', uiName: 'Sword');
      // The selection carries an unsaved rename that must survive.
      final selected = listed.copyWith(uiName: 'Renamed', comment: 'Old');
      final store = Store<AppState>(
        initialState: const AppState().copyWith(
          selectedItem: selected,
          items: const PaginatedResult<ItemModel>(
            items: [listed],
            totalItems: 1,
            totalPages: 1,
            currentPage: 1,
            pageSize: 10,
          ),
        ),
      );

      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json({
            'id': 'item-1',
            'uiName': 'Sword',
            'comment': 'Boss drop',
          });

      await store.dispatchAndWait(
        ModelNotesUpdateAction(itemKind, listed, 'Boss drop'),
      );

      expect(store.state.items.items.single.comment, 'Boss drop');
      expect(store.state.selectedItem!.comment, 'Boss drop');
      expect(store.state.selectedItem!.uiName, 'Renamed');
    });

    test('leaves a selection of another item alone', () async {
      const listed = ItemModel(id: 'item-1', uiName: 'Sword');
      const other = ItemModel(id: 'item-2', uiName: 'Shield', comment: 'Old');
      final store = Store<AppState>(
        initialState: const AppState().copyWith(
          selectedItem: other,
          items: const PaginatedResult<ItemModel>(
            items: [listed, other],
            totalItems: 2,
            totalPages: 1,
            currentPage: 1,
            pageSize: 10,
          ),
        ),
      );

      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json({
            'id': 'item-1',
            'uiName': 'Sword',
            'comment': 'Boss drop',
          });

      await store.dispatchAndWait(
        ModelNotesUpdateAction(itemKind, listed, 'Boss drop'),
      );

      expect(store.state.selectedItem, other);
    });
  });

  group('CopyModelsAction<ItemModel>', () {
    const project = Project(id: 'p1', displayName: 'P1', key: 'p1');
    const source = ItemModel(
      id: 'item-1',
      uiName: 'Sword',
      key: 'sword',
      projectId: 'p1',
    );

    Store<AppState> storeWith(ItemModel listed) => Store<AppState>(
      initialState: const AppState().copyWith(
        selectedProject: project,
        selectedItem: listed,
        items: PaginatedResult<ItemModel>(
          items: [listed],
          totalItems: 1,
          totalPages: 1,
          currentPage: 1,
          pageSize: 10,
        ),
      ),
    );

    test(
      'appends a copy into the open project and keeps the selection',
      () async {
        final store = storeWith(source);
        ApiService().itemApi.apiClient.dio.httpClientAdapter =
            FakeHttpClientAdapter.json({
              'id': 'item-2',
              'uiName': 'Sword (Copy)',
              'key': 'sword-copy',
              'projectId': 'p1',
            });

        await store.dispatchAndWait(
          CopyModelsAction(
            itemKind,
            source,
            const CopyModelResult(
              targetProject: project,
              name: 'Sword (Copy)',
              key: 'sword-copy',
            ),
          ),
        );

        expect(store.state.items.items.map((i) => i.id), ['item-1', 'item-2']);
        expect(store.state.items.totalItems, 2);
        expect(store.state.selectedItem, source);
      },
    );

    test(
      'addresses a model without projectId through the open project',
      () async {
        const unscoped = ItemModel(id: 'item-1', uiName: 'Sword', key: 'sword');
        final store = storeWith(unscoped);
        late Uri requested;
        ApiService().itemApi.apiClient.dio.httpClientAdapter =
            FakeHttpClientAdapter((options) {
              requested = options.uri;
              return ResponseBody.fromString(
                '{"id":"item-2","uiName":"Sword (Copy)","projectId":"p1"}',
                200,
                headers: {
                  Headers.contentTypeHeader: [Headers.jsonContentType],
                },
              );
            });

        await store.dispatchAndWait(
          CopyModelsAction(
            itemKind,
            unscoped,
            const CopyModelResult(
              targetProject: project,
              name: 'Sword (Copy)',
              key: 'sword-copy',
            ),
          ),
        );

        expect(requested.path, endsWith('/project/p1/item/item-1/copy'));
      },
    );

    test(
      'addresses a model with an empty projectId through the open project',
      () async {
        const unscoped = ItemModel(
          id: 'item-1',
          uiName: 'Sword',
          key: 'sword',
          projectId: '',
        );
        final store = storeWith(unscoped);
        late Uri requested;
        ApiService().itemApi.apiClient.dio.httpClientAdapter =
            FakeHttpClientAdapter((options) {
              requested = options.uri;
              return ResponseBody.fromString(
                '{"id":"item-2","uiName":"Sword (Copy)","projectId":"p1"}',
                200,
                headers: {
                  Headers.contentTypeHeader: [Headers.jsonContentType],
                },
              );
            });

        await store.dispatchAndWait(
          CopyModelsAction(
            itemKind,
            unscoped,
            const CopyModelResult(
              targetProject: project,
              name: 'Sword (Copy)',
              key: 'sword-copy',
            ),
          ),
        );

        expect(requested.path, endsWith('/project/p1/item/item-1/copy'));
      },
    );

    test(
      'appends a copy whose response lacks a projectId under the target',
      () async {
        final store = storeWith(source);
        ApiService().itemApi.apiClient.dio.httpClientAdapter =
            FakeHttpClientAdapter.json({
              'id': 'item-2',
              'uiName': 'Sword (Copy)',
              'key': 'sword-copy',
            });

        await store.dispatchAndWait(
          CopyModelsAction(
            itemKind,
            source,
            const CopyModelResult(
              targetProject: project,
              name: 'Sword (Copy)',
              key: 'sword-copy',
            ),
          ),
        );

        expect(store.state.items.items.map((i) => i.id), ['item-1', 'item-2']);
        expect(store.state.items.items.last.projectId, 'p1');
        expect(store.state.items.totalItems, 2);
      },
    );

    test('fails when the backend rejects the copy', () async {
      final store = storeWith(source);
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json({
            'title': 'Conflict',
            'status': 409,
            'detail': 'An item with this key already exists.',
          }, statusCode: 409);

      // The store has no wrapError, so a backend error reaches the caller.
      await expectLater(
        store.dispatchAndWait(
          CopyModelsAction(
            itemKind,
            source,
            const CopyModelResult(
              targetProject: project,
              name: 'Sword',
              key: 'sword',
            ),
          ),
        ),
        throwsA(isA<DioException>()),
      );
      expect(store.state.items.items, [source]);
    });
  });

  group('ItemGroupUpdateAction', () {
    const lore = PaginatedResult<ItemLoreDto>(
      items: [ItemLoreDto(id: 'l1', text: 'Line', orderIndex: 0)],
      totalItems: 1,
      totalPages: 1,
      currentPage: 1,
      pageSize: 10,
    );
    const enchantments = PaginatedResult<ItemEnchantmentDto>(
      items: [ItemEnchantmentDto(id: 'e1', name: 'sharpness', level: 2)],
      totalItems: 1,
      totalPages: 1,
      currentPage: 1,
      pageSize: 10,
    );
    const item = ItemModel(
      id: 'item-1',
      uiName: 'Sword',
      lore: lore,
      enchantments: enchantments,
    );

    Store<AppState> storeWithItem() => Store<AppState>(
      initialState: const AppState().copyWith(
        selectedItem: item,
        items: const PaginatedResult<ItemModel>(
          items: [item],
          totalItems: 1,
          totalPages: 1,
          currentPage: 1,
          pageSize: 10,
        ),
      ),
    );

    test('saves the group, keeps the lore and resets the enchantments '
        'without leaving unsaved changes', () async {
      final store = storeWithItem();
      Object? sent;
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            sent = options.data;
            return FakeHttpClientAdapter.response({
              'id': 'item-1',
              'uiName': 'Sword',
              'groupName': 'armor',
            });
          });

      await store.dispatchAndWait(ItemGroupUpdateAction(EnchantmentGroup.armor));

      expect((sent as Map)['groupName'], 'armor');
      final selected = store.state.selectedItem!;
      expect(selected.groupName, EnchantmentGroup.armor);
      expect(selected.lore, lore);
      expect(selected.enchantments, ItemModel.defaultEnchantments);
      expect(
        store.state.items.items.single.groupName,
        EnchantmentGroup.armor,
      );
      expect(store.state.unsavedChanges, isNull);
    });

    test('a failed save keeps the old group and the enchantments', () async {
      final store = storeWithItem();
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json({'status': 500}, statusCode: 500);

      // The store has no wrapError, so the backend's error is rethrown.
      await expectLater(
        store.dispatchAndWait(ItemGroupUpdateAction(EnchantmentGroup.armor)),
        throwsA(anything),
      );

      expect(store.state.selectedItem, item);
      expect(store.state.items.items.single, item);
    });
  });
}
