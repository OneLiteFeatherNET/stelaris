import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';

final List<DetailTab> _tabs = [
  DetailTab('general', (_) => 'General', formerIds: ['meta']),
  DetailTab('enchantments', (_) => 'Enchantments'),
  DetailTab('lore', (_) => 'Lore'),
];

/// The index [initialTabIndex] picks at [location].
Future<int> _indexAt(WidgetTester tester, String location) async {
  late int index;
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/items/:$modelIdParameter',
        builder: (context, state) {
          index = initialTabIndex(context, _tabs);
          return const SizedBox();
        },
      ),
    ],
  );
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
  return index;
}

void main() {
  group('initialTabIndex', () {
    testWidgets('a named tab gives its index', (tester) async {
      expect(await _indexAt(tester, '/items/i1?tab=lore'), 2);
    });

    testWidgets('the name is matched case-insensitively', (tester) async {
      expect(await _indexAt(tester, '/items/i1?tab=ENCHANTMENTS'), 1);
    });

    testWidgets('a former id gives the tab it was merged into', (tester) async {
      expect(await _indexAt(tester, '/items/i1?tab=meta'), 0);
    });

    testWidgets('no parameter gives the first tab', (tester) async {
      expect(await _indexAt(tester, '/items/i1'), 0);
    });

    testWidgets('an unknown name gives the first tab', (tester) async {
      expect(await _indexAt(tester, '/items/i1?tab=nonsense'), 0);
    });
  });

  group('detailLocation', () {
    test('without a tab names the model below the list', () {
      expect(detailLocation('/items', 'i1'), '/items/i1');
    });

    test('with a tab adds its id', () {
      expect(
        detailLocation(
          '/fonts',
          'f1',
          DetailTab('characters', (_) => 'Characters'),
        ),
        '/fonts/f1?tab=characters',
      );
    });

    test('without an id is the list itself', () {
      expect(detailLocation('/items', null), '/items');
      expect(detailLocation('/items', ''), '/items');
    });

    test('escapes what the id holds beyond a path segment', () {
      expect(detailLocation('/items', 'a/b'), '/items/a%2Fb');
    });
  });

  group('isDetailLocation', () {
    test('is true for a model below the list, with or without a tab', () {
      expect(isDetailLocation('/items', '/items/i1'), isTrue);
      expect(isDetailLocation('/items', '/items/i1?tab=lore'), isTrue);
    });

    test('is false for the list, another list and deeper paths', () {
      expect(isDetailLocation('/items', '/items'), isFalse);
      expect(isDetailLocation('/items', '/items/'), isFalse);
      expect(isDetailLocation('/items', '/fonts/f1'), isFalse);
      expect(isDetailLocation('/items', '/items/i1/more'), isFalse);
    });
  });
}
