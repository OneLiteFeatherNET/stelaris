import 'package:async_redux/async_redux.dart';
import 'package:dio/dio.dart';
import 'package:stelaris/api/client_api.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Where a model list lives in the state and where its pages come from.
///
/// Each kind of model describes its list once, and its init, load-more and
/// refresh actions build on it.
class ModelList<T extends DataModel> {
  ModelList({required this.of, required this.withList, required this.api});

  /// Reads the list from the state.
  final PaginatedResult<T> Function(AppState state) of;

  /// Writes [list] into the state.
  final AppState Function(AppState state, PaginatedResult<T> list) withList;

  /// The API the pages come from, looked up when a page is requested.
  final ClientAPI<T> Function() api;

  /// Requests the first page of the open project.
  Future<PaginatedResult<T>> firstPage(AppState state) => api().getPage(
    page: 1,
    size: of(state).requestSize,
    projectId: state.selectedProject?.id,
  );

  /// Requests the first page of the open project and puts it in place of the
  /// list, unless [currentState] shows another project opened while it
  /// loaded: the page then belongs to the project that was left.
  Future<AppState?> replaceWithFirstPage(
    AppState Function() currentState,
  ) async {
    final String? projectId = currentState().selectedProject?.id;
    final PaginatedResult<T> page = await firstPage(currentState());
    if (currentState().selectedProject?.id != projectId) return null;
    return withList(currentState(), page);
  }
}

/// Lets a list load that failed count as failed instead of throwing, with
/// the backend's problem detail as the reason when it sent one: the pages
/// ask `isFailed` and `exceptionFor`, or the status of the dispatch.
mixin ReportsListLoadFailure on ReduxAction<AppState> {
  @override
  Object? wrapError(Object error, StackTrace stackTrace) => UserException(
    error is DioException
        ? ProblemDetail.fromDioException(error).displayMessage
        : '$error',
  ).withDialog(false);
}

/// Loads the first page of [list] when none is loaded. The overview
/// dispatches it when it opens; further pages are loaded by scrolling, so a
/// list that already has a page is left alone.
///
/// A failed load doesn't throw, see [ReportsListLoadFailure]: the overview
/// shows the reason while nothing is loaded.
class InitListAction<T extends DataModel>
    extends ReduxAction<AppState>
    with ReportsListLoadFailure {
  InitListAction(this.list);

  final ModelList<T> list;

  @override
  Future<AppState?> reduce() async {
    if (list.of(state).items.isNotEmpty) return null;
    return list.replaceWithFirstPage(() => state);
  }
}

/// Appends the next page of [list], if there is one.
///
/// While it loads, `isWaiting` is true for the concrete action type, and
/// another one of that type dispatched meanwhile is dropped. A failed load
/// doesn't throw, see [ReportsListLoadFailure].
class LoadMoreListAction<T extends DataModel>
    extends ReduxAction<AppState>
    with NonReentrant, ReportsListLoadFailure {
  LoadMoreListAction(this.list);

  final ModelList<T> list;

  @override
  Future<AppState?> reduce() async {
    final current = list.of(state);
    if (!current.hasNextPage) return null;

    final next = await list.api().getPage(
      page: current.currentPage + 1,
      size: current.requestSize,
      projectId: state.selectedProject?.id,
    );

    // A project switch or refresh replaced the list while the page
    // loaded, so the page no longer continues it.
    if (!identical(list.of(state), current)) return null;

    return list.withList(state, current.append(next, idOf: (item) => item.id));
  }
}

/// Refetches the first page of [list] and replaces what was loaded,
/// however many pages that was. Used by the manual refresh of the overview.
/// A failed refresh keeps the list and doesn't throw, see
/// [ReportsListLoadFailure].
class RefreshListAction<T extends DataModel>
    extends ReduxAction<AppState>
    with ReportsListLoadFailure {
  RefreshListAction(this.list);

  final ModelList<T> list;

  @override
  Future<AppState?> reduce() => list.replaceWithFirstPage(() => state);
}

/// Asks [fetch] once more for the page [list] ends on, after one of its
/// items was removed in the backend, to hand it to
/// [PaginatedLoading.removing].
///
/// Null when no page follows, so no item moved up, or when asking failed,
/// for whatever reason, an unreadable answer included: the removal itself
/// worked and isn't reported as failed, loading more then only skips one
/// item
Future<PaginatedResult<T>?> reloadLastPage<T>(
  PaginatedResult<T> list,
  Future<PaginatedResult<T>> Function(int page, int size) fetch,
) async {
  if (!list.hasNextPage) return null;
  try {
    return await fetch(list.currentPage, list.requestSize);
  } catch (_) {
    return null;
  }
}

/// What the list actions share when loading a [PaginatedResult] page by page.
extension PaginatedLoading<T> on PaginatedResult<T> {
  /// The size to request further pages in: the size of the loaded pages, or
  /// 10 before any page was loaded.
  int get requestSize => pageSize == 0 ? 10 : pageSize;

  /// Appends [next], the page after [currentPage], to the loaded items. The
  /// counts of [next] win; where the backend left them out (0), the loaded
  /// ones or what was requested are kept.
  ///
  /// Items whose id, read by [idOf], is already loaded are left out: an item
  /// created here was added at the end of the list and comes again with its
  /// page
  PaginatedResult<T> append(
    PaginatedResult<T> next, {
    required Object? Function(T item) idOf,
  }) => copyWith(
    items: [...items, ..._notLoaded(next.items, idOf)],
    totalItems: next.totalItems != 0 ? next.totalItems : totalItems,
    totalPages: next.totalPages != 0 ? next.totalPages : totalPages,
    currentPage: next.currentPage != 0 ? next.currentPage : currentPage + 1,
    pageSize: next.pageSize != 0 ? next.pageSize : requestSize,
  );

  /// The items of [page] whose id, read by [idOf], isn't loaded
  Iterable<T> _notLoaded(List<T> page, Object? Function(T item) idOf) {
    final Set<Object?> loaded = {for (final T item in items) idOf(item)};
    return page.where((item) => !loaded.contains(idOf(item)));
  }

  /// Appends [item], which was just created in the backend, and counts it.
  PaginatedResult<T> adding(T item) =>
      copyWith(items: [...items, item], totalItems: totalItems + 1);

  /// Replaces the items [test] matches with [item]. The counts stay.
  PaginatedResult<T> replacingWhere(bool Function(T item) test, T item) =>
      copyWith(
        items: [for (final T entry in items) test(entry) ? item : entry],
      );

  /// Removes the item with [id], read by [idOf], which was just deleted in
  /// the backend, and counts one less, even when it wasn't loaded: the
  /// backend has one less either way
  ///
  /// Removing moves every item behind it one place up in the backend, so the
  /// first item of the next page moves onto the last loaded one.
  /// [reloadedPage] is that page asked for once more, see [reloadLastPage]:
  /// its items that aren't loaded yet are taken, and its counts where it has
  /// them. Without it, loading more would skip that item
  PaginatedResult<T> removing(
    Object? id, {
    required Object? Function(T item) idOf,
    PaginatedResult<T>? reloadedPage,
  }) {
    final PaginatedResult<T> removed = copyWith(
      items: [
        for (final T item in items)
          if (idOf(item) != id) item,
      ],
      totalItems: totalItems - 1,
    );
    if (reloadedPage == null) return removed;
    return removed.copyWith(
      items: [
        ...removed.items,
        ...removed._notLoaded(reloadedPage.items, idOf),
      ],
      totalItems: reloadedPage.totalItems != 0
          ? reloadedPage.totalItems
          : removed.totalItems,
      totalPages: reloadedPage.totalPages != 0
          ? reloadedPage.totalPages
          : totalPages,
    );
  }
}
