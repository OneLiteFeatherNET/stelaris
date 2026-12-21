import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris_models/stelaris_models.dart';

PaginatedResult<String> page(
  List<String> items, {
  int totalItems = 0,
  int totalPages = 0,
  int currentPage = 0,
  int pageSize = 0,
}) => PaginatedResult<String>(
  items: items,
  totalItems: totalItems,
  totalPages: totalPages,
  currentPage: currentPage,
  pageSize: pageSize,
);

/// The strings of the tests are their own ids
Object? idOf(String item) => item;

void main() {
  group('requestSize', () {
    test('is the size of the loaded pages', () {
      expect(page(const [], pageSize: 25).requestSize, 25);
    });

    test('falls back to 10 before any page was loaded', () {
      expect(page(const []).requestSize, 10);
    });
  });

  group('append', () {
    test('appends the items and takes the counts of the next page', () {
      final loaded = page(
        const ['a', 'b'],
        totalItems: 5,
        totalPages: 3,
        currentPage: 1,
        pageSize: 2,
      );
      final next = page(
        const ['c', 'd'],
        totalItems: 6,
        totalPages: 3,
        currentPage: 2,
        pageSize: 2,
      );

      final merged = loaded.append(next, idOf: idOf);

      expect(merged.items, ['a', 'b', 'c', 'd']);
      expect(merged.totalItems, 6);
      expect(merged.totalPages, 3);
      expect(merged.currentPage, 2);
      expect(merged.pageSize, 2);
    });

    test('keeps the loaded counts and the requested page where the next '
        'page left them out', () {
      final loaded = page(
        const ['a', 'b'],
        totalItems: 6,
        totalPages: 3,
        currentPage: 1,
        pageSize: 2,
      );

      final merged = loaded.append(page(const ['c', 'd']), idOf: idOf);

      expect(merged.items, ['a', 'b', 'c', 'd']);
      expect(merged.totalItems, 6);
      expect(merged.totalPages, 3);
      expect(merged.currentPage, 2);
      expect(merged.pageSize, 2);
    });

    test('leaves out the items that are already loaded', () {
      // A created item was added at the end and comes again with its page
      final loaded = page(const ['a', 'b', 'x'], currentPage: 1, pageSize: 2);

      final merged = loaded.append(
        page(const ['c', 'x'], currentPage: 2),
        idOf: idOf,
      );

      expect(merged.items, ['a', 'b', 'x', 'c']);
    });
  });

  final loaded = page(
    const ['a', 'b', 'c'],
    totalItems: 7,
    totalPages: 3,
    currentPage: 1,
    pageSize: 3,
  );

  /// Expects [result] to keep the paging of [loaded].
  void expectSamePaging(PaginatedResult<String> result) {
    expect(result.totalPages, 3);
    expect(result.currentPage, 1);
    expect(result.pageSize, 3);
  }

  group('adding', () {
    test('appends the item and counts it', () {
      final result = loaded.adding('d');

      expect(result.items, ['a', 'b', 'c', 'd']);
      expect(result.totalItems, 8);
      expectSamePaging(result);
    });
  });

  group('replacingWhere', () {
    test('replaces the matching item and keeps the counts', () {
      final result = loaded.replacingWhere((e) => e == 'b', 'B');

      expect(result.items, ['a', 'B', 'c']);
      expect(result.totalItems, 7);
      expectSamePaging(result);
    });

    test('leaves the items alone when none matches', () {
      final result = loaded.replacingWhere((e) => e == 'x', 'X');

      expect(result.items, ['a', 'b', 'c']);
    });
  });

  group('removing', () {
    test('removes the item with the id and counts one less', () {
      final result = loaded.removing('b', idOf: idOf);

      expect(result.items, ['a', 'c']);
      expect(result.totalItems, 6);
      expectSamePaging(result);
    });

    test('counts one less even when the item was not loaded', () {
      final result = loaded.removing('x', idOf: idOf);

      expect(result.items, ['a', 'b', 'c']);
      expect(result.totalItems, 6);
    });

    test('takes the new items and the counts of the last page asked for '
        'again', () {
      // Two pages of 2 were loaded, then 'b' was removed: 'e' moved up from
      // the third page onto the second one
      final loaded = page(
        const ['a', 'b', 'c', 'd'],
        totalItems: 7,
        totalPages: 4,
        currentPage: 2,
        pageSize: 2,
      );
      final reloadedPage = page(
        const ['d', 'e'],
        totalItems: 6,
        totalPages: 3,
        currentPage: 2,
        pageSize: 2,
      );

      final result = loaded.removing(
        'b',
        idOf: idOf,
        reloadedPage: reloadedPage,
      );

      expect(result.items, ['a', 'c', 'd', 'e']);
      expect(result.totalItems, 6);
      expect(result.totalPages, 3);
      expect(result.currentPage, 2);
      expect(result.pageSize, 2);
    });

    test('keeps its own counts where the page asked for again left them '
        'out', () {
      final loaded = page(
        const ['a', 'b', 'c'],
        totalItems: 7,
        totalPages: 4,
        currentPage: 1,
        pageSize: 2,
      );

      final result = loaded.removing(
        'b',
        idOf: idOf,
        reloadedPage: page(const ['c', 'd']),
      );

      expect(result.items, ['a', 'c', 'd']);
      expect(result.totalItems, 6);
      expect(result.totalPages, 4);
    });
  });
}
