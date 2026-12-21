import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/model/model_grid.dart';

void main() {
  Future<void> pumpGrid(
    WidgetTester tester, {
    required double width,
    int count = 5,
    VoidCallback? onLoadMore,
    bool hasMore = false,
    bool isLoadingMore = false,
  }) {
    tester.view.physicalSize = Size(width, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ModelGrid<int>(
            items: List.generate(count, (index) => index),
            itemBuilder: (context, item) =>
                Text('card $item', key: ValueKey(item)),
            onLoadMore: onLoadMore,
            hasMore: hasMore,
            isLoadingMore: isLoadingMore,
          ),
        ),
      ),
    );
  }

  /// How many cards share the row of the first one.
  int columns(WidgetTester tester, int count) {
    final top = tester.getTopLeft(find.byKey(const ValueKey(0))).dy;
    return [
      for (var index = 0; index < count; index++)
        if (tester.getTopLeft(find.byKey(ValueKey(index))).dy == top) index,
    ].length;
  }

  testWidgets('fits as many columns as cards of 320 px', (tester) async {
    await pumpGrid(tester, width: 700);

    expect(ModelGrid.columnsFor(700), 2);
    expect(columns(tester, 5), 2);
  });

  testWidgets('shows at most four columns', (tester) async {
    await pumpGrid(tester, width: 2000);

    expect(columns(tester, 5), 4);
  });

  testWidgets('a narrow grid has one column', (tester) async {
    await pumpGrid(tester, width: 300);

    expect(columns(tester, 2), 1);
  });

  testWidgets('cards are as high as the card height', (tester) async {
    await pumpGrid(tester, width: 700);

    final first = tester.getTopLeft(find.byKey(const ValueKey(0))).dy;
    final below = tester.getTopLeft(find.byKey(const ValueKey(2))).dy;
    expect(below - first, 148 + ModelGrid.spacing);
  });

  testWidgets('shows a footer while more items load', (tester) async {
    await pumpGrid(
      tester,
      width: 700,
      onLoadMore: () {},
      hasMore: true,
      isLoadingMore: true,
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('asks for more items when scrolled near the end', (tester) async {
    var asked = 0;
    await pumpGrid(
      tester,
      width: 700,
      count: 60,
      onLoadMore: () => asked++,
      hasMore: true,
    );

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -4000));
    await tester.pump(const Duration(milliseconds: 300));

    expect(asked, 1);
  });

  testWidgets('asks for more items when the first ones fit on screen', (
    tester,
  ) async {
    var asked = 0;
    await pumpGrid(
      tester,
      width: 700,
      count: 2,
      onLoadMore: () => asked++,
      hasMore: true,
    );

    await tester.pump(const Duration(milliseconds: 300));

    expect(asked, 1);
  });

  testWidgets('asks only once when loading more brings nothing', (
    tester,
  ) async {
    var asked = 0;
    var count = 4;
    var loading = false;
    late StateSetter setLoading;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              setLoading = setState;
              return ModelGrid<int>(
                items: List.generate(count, (index) => index),
                itemBuilder: (context, item) => Text('card $item'),
                hasMore: true,
                isLoadingMore: loading,
                onLoadMore: () {
                  asked++;
                  // A load that fails: it runs, then ends without items
                  setLoading(() => loading = true);
                  Future<void>.delayed(const Duration(milliseconds: 50), () {
                    setLoading(() => loading = false);
                  });
                },
              );
            },
          ),
        ),
      ),
    );
    // A page arrives, and the items still fit on screen
    setLoading(() => count++);

    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(asked, 1);
  });

  testWidgets('keeps asking while loading more brings items', (tester) async {
    var asked = 0;
    var count = 1;
    var loading = false;
    late StateSetter setLoading;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              setLoading = setState;
              return ModelGrid<int>(
                items: List.generate(count, (index) => index),
                itemBuilder: (context, item) => Text('card $item'),
                hasMore: count < 6,
                isLoadingMore: loading,
                onLoadMore: () {
                  asked++;
                  setLoading(() => loading = true);
                  Future<void>.delayed(const Duration(milliseconds: 50), () {
                    setLoading(() {
                      loading = false;
                      count += 2;
                    });
                  });
                },
              );
            },
          ),
        ),
      ),
    );
    setLoading(() => count++);

    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(asked, 2);
  });

  testWidgets('asks for nothing without more items', (tester) async {
    var asked = 0;
    await pumpGrid(tester, width: 700, count: 60, onLoadMore: () => asked++);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -4000));
    await tester.pump(const Duration(milliseconds: 300));

    expect(asked, 0);
  });
}
