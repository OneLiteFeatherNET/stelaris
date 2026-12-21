import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/item/item_enchantment_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../../../support/fake_http_client_adapter.dart';

/// Sets the selected item, as the form or a click on another item would.
class _SelectItem extends ReduxAction<AppState> {
  _SelectItem(this.item);

  final ItemModel item;

  @override
  AppState reduce() => state.copyWith(selectedItem: item);
}

void main() {
  group('ItemEnchantmentFetchAction', () {
    test('starts over at the first page when more pages were loaded '
        '(regression)', () async {
      const item = ItemModel(
        id: 'item-1',
        uiName: 'item',
        enchantments: PaginatedResult(
          items: [
            ItemEnchantmentDto(id: 'e1', name: 'sharpness', level: 1),
            ItemEnchantmentDto(id: 'e2', name: 'unbreaking', level: 2),
            ItemEnchantmentDto(id: 'e3', name: 'mending', level: 1),
          ],
          totalItems: 3,
          totalPages: 2,
          currentPage: 2,
          pageSize: 2,
        ),
      );
      final store = Store<AppState>(
        initialState: const AppState(selectedItem: item),
      );
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter(
            (options) => FakeHttpClientAdapter.response(
              options.uri.queryParameters['page'] == '0'
                  ? {
                      'items': [
                        {'id': 'e1', 'name': 'sharpness', 'level': 1},
                        {'id': 'e2', 'name': 'unbreaking', 'level': 2},
                      ],
                      'totalItems': 3,
                      'totalPages': 2,
                      'currentPage': 1,
                      'pageSize': 2,
                    }
                  : {
                      'items': [
                        {'id': 'e3', 'name': 'mending', 'level': 1},
                      ],
                      'totalItems': 3,
                      'totalPages': 2,
                      'currentPage': 2,
                      'pageSize': 2,
                    },
            ),
          );

      await store.dispatchAndWait(ItemEnchantmentFetchAction());

      final enchantments = store.state.selectedItem!.enchantments;
      expect(enchantments.items.map((e) => e.id), ['e1', 'e2']);
      expect(enchantments.currentPage, 1);
    });

    test('asks for the first page in the size of the other lists', () async {
      final store = Store<AppState>(
        initialState: const AppState(
          selectedItem: ItemModel(id: 'item-1', uiName: 'item'),
        ),
      );
      String? size;
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            size = options.uri.queryParameters['size'];
            return FakeHttpClientAdapter.response(const {'items': []});
          });

      await store.dispatchAndWait(ItemEnchantmentFetchAction());

      expect(size, '10');
    });
  });

  group('ItemEnchantmentLoadMoreAction', () {
    const item = ItemModel(
      id: 'item-1',
      uiName: 'item',
      enchantments: PaginatedResult(
        items: [ItemEnchantmentDto(id: 'e1', name: 'sharpness', level: 1)],
        totalItems: 4,
        totalPages: 2,
        currentPage: 1,
        pageSize: 2,
      ),
    );
    const nextPage = {
      'items': [
        {'id': 'e2', 'name': 'unbreaking', 'level': 2},
      ],
      'totalItems': 4,
      'totalPages': 2,
      'currentPage': 2,
      'pageSize': 2,
    };

    Store<AppState> storeWith(ItemModel item) =>
        Store<AppState>(initialState: AppState(selectedItem: item));

    test('appends the next enchantments to the loaded ones', () async {
      final store = storeWith(item);
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json(nextPage);

      await store.dispatchAndWait(ItemEnchantmentLoadMoreAction());

      expect(store.state.selectedItem!.enchantments.items.map((e) => e.id), [
        'e1',
        'e2',
      ]);
      expect(store.state.selectedItem!.enchantments.currentPage, 2);
    });

    test('counts failed next enchantments as failed and keeps the loaded '
        'ones', () async {
      final store = storeWith(item);
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json({
            'title': 'Service Unavailable',
            'status': 503,
            'detail': 'The database is down',
          }, statusCode: 503);

      await store.dispatchAndWait(ItemEnchantmentLoadMoreAction());

      expect(store.isFailed(ItemEnchantmentLoadMoreAction), isTrue);
      expect(
        store.exceptionFor(ItemEnchantmentLoadMoreAction)?.message,
        'The database is down',
      );
      expect(store.state.selectedItem!.enchantments.items.map((e) => e.id), [
        'e1',
      ]);
    });

    test('asks for a page of 10 when the page size is unknown '
        '(regression)', () async {
      final store = storeWith(
        item.copyWith(enchantments: item.enchantments.copyWith(pageSize: 0)),
      );
      String? size;
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            size = options.uri.queryParameters['size'];
            return FakeHttpClientAdapter.response(nextPage);
          });

      await store.dispatchAndWait(ItemEnchantmentLoadMoreAction());

      expect(size, '10');
    });

    test('counts as waiting while the next enchantments load', () async {
      final store = storeWith(item);
      bool? waitingDuringRequest;
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            waitingDuringRequest = store.isWaiting(ItemEnchantmentLoadMoreAction);
            return FakeHttpClientAdapter.response(nextPage);
          });

      await store.dispatchAndWait(ItemEnchantmentLoadMoreAction());

      expect(waitingDuringRequest, isTrue);
      expect(store.isWaiting(ItemEnchantmentLoadMoreAction), isFalse);
    });

    test('loads the next page only once when asked twice in a row '
        '(regression)', () async {
      final store = storeWith(item);
      var requests = 0;
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            requests++;
            return FakeHttpClientAdapter.response(nextPage);
          });

      await Future.wait([
        store.dispatchAndWait(ItemEnchantmentLoadMoreAction()),
        store.dispatchAndWait(ItemEnchantmentLoadMoreAction()),
      ]);

      expect(requests, 1);
      expect(store.state.selectedItem!.enchantments.items.map((e) => e.id), [
        'e1',
        'e2',
      ]);
    });

    test('keeps form edits made while the next enchantments load '
        '(regression)', () async {
      final store = storeWith(item);
      ApiService()
          .itemApi
          .apiClient
          .dio
          .httpClientAdapter = FakeHttpClientAdapter((options) {
        store.dispatchSync(
          _SelectItem(store.state.selectedItem!.copyWith(uiName: 'Renamed')),
        );
        return FakeHttpClientAdapter.response(nextPage);
      });

      await store.dispatchAndWait(ItemEnchantmentLoadMoreAction());

      expect(store.state.selectedItem!.uiName, 'Renamed');
      expect(store.state.selectedItem!.enchantments.items.map((e) => e.id), [
        'e1',
        'e2',
      ]);
    });

    test('drops the next enchantments when another item is selected while '
        'they load (regression)', () async {
      const other = ItemModel(id: 'item-2', uiName: 'other');
      final store = storeWith(item);
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            store.dispatchSync(_SelectItem(other));
            return FakeHttpClientAdapter.response(nextPage);
          });

      await store.dispatchAndWait(ItemEnchantmentLoadMoreAction());

      expect(store.state.selectedItem, other);
    });

    test('drops the next enchantments when the loaded ones changed while '
        'they load', () async {
      final store = storeWith(item);
      ApiService()
          .itemApi
          .apiClient
          .dio
          .httpClientAdapter = FakeHttpClientAdapter((options) {
        store.dispatchSync(
          _SelectItem(
            store.state.selectedItem!.copyWith(
              enchantments: const PaginatedResult(
                items: [
                  ItemEnchantmentDto(id: 'fresh', name: 'mending', level: 1),
                ],
                totalItems: 1,
                totalPages: 1,
                currentPage: 1,
                pageSize: 2,
              ),
            ),
          ),
        );
        return FakeHttpClientAdapter.response(nextPage);
      });

      await store.dispatchAndWait(ItemEnchantmentLoadMoreAction());

      expect(store.state.selectedItem!.enchantments.items.map((e) => e.id), [
        'fresh',
      ]);
    });
  });
  group('ItemEnchantmentDeleteAction', () {
    const e1 = ItemEnchantmentDto(id: 'e1', name: 'sharpness', level: 1);
    const e2 = ItemEnchantmentDto(id: 'e2', name: 'unbreaking', level: 2);
    const item = ItemModel(
      id: 'item-1',
      uiName: 'item',
      enchantments: PaginatedResult(
        items: [e1, e2],
        totalItems: 6,
        totalPages: 3,
        currentPage: 1,
        pageSize: 2,
      ),
    );

    /// Answers the delete with [e1] and a page request with [reloadedPage],
    /// after running [meanwhile] in [store]
    void respond(
      Store<AppState> store, {
      Object? reloadedPage,
      void Function()? meanwhile,
    }) {
      ApiService().itemApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            meanwhile?.call();
            return options.method == 'DELETE'
                ? FakeHttpClientAdapter.response(e1.toJson())
                : FakeHttpClientAdapter.response(reloadedPage ?? const {});
          });
    }

    List<String?> ids(Store<AppState> store) =>
        store.state.selectedItem!.enchantments.items.map((e) => e.id).toList();

    test('brings in the enchantment that moved up onto the loaded page, '
        'which loading more would skip', () async {
      final store = Store<AppState>(
        initialState: const AppState(selectedItem: item),
      );
      respond(
        store,
        reloadedPage: {
          'items': [
            e2.toJson(),
            {'id': 'e3', 'name': 'mending', 'level': 1},
          ],
          'totalItems': 5,
          'totalPages': 3,
          'currentPage': 1,
          'pageSize': 2,
        },
      );

      await store.dispatchAndWait(ItemEnchantmentDeleteAction(e1));

      expect(ids(store), ['e2', 'e3']);
      expect(store.state.selectedItem!.enchantments.totalItems, 5);
    });

    test('keeps form edits made while the enchantment is deleted '
        '(regression)', () async {
      final store = Store<AppState>(
        initialState: const AppState(selectedItem: item),
      );
      respond(
        store,
        meanwhile: () => store.dispatchSync(
          _SelectItem(store.state.selectedItem!.copyWith(uiName: 'Renamed')),
        ),
      );

      await store.dispatchAndWait(ItemEnchantmentDeleteAction(e1));

      expect(store.state.selectedItem!.uiName, 'Renamed');
      expect(ids(store), ['e2']);
    });

    test('leaves another selected item alone (regression)', () async {
      const other = ItemModel(id: 'item-2', uiName: 'other');
      final store = Store<AppState>(
        initialState: const AppState(selectedItem: item),
      );
      respond(
        store,
        meanwhile: () => store.dispatchSync(_SelectItem(other)),
      );

      await store.dispatchAndWait(ItemEnchantmentDeleteAction(e1));

      expect(store.state.selectedItem, other);
    });
  });
}
