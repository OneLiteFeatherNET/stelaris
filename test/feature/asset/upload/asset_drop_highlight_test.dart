import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/asset/upload/asset_drop_highlight.dart';

void main() {
  Future<void> pumpHighlight(
    WidgetTester tester, {
    required bool dragging,
    bool rejected = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: AssetDropHighlight(
        dragging: dragging,
        rejected: rejected,
        label: 'Drop to upload',
        rejectedLabel: 'Only .ogg files',
        child: const SizedBox.expand(),
      ),
    ),
  );

  double opacity(WidgetTester tester) => tester
      .widget<AnimatedOpacity>(
        find.ancestor(
          of: find.byKey(const Key('asset_drop_highlight')),
          matching: find.byType(AnimatedOpacity),
        ),
      )
      .opacity;

  testWidgets('fades in while files are dragged and out after', (tester) async {
    await pumpHighlight(tester, dragging: false);
    expect(opacity(tester), 0);

    await pumpHighlight(tester, dragging: true);
    expect(opacity(tester), 1);
    expect(find.text('Drop to upload'), findsOneWidget);

    await pumpHighlight(tester, dragging: false);
    expect(opacity(tester), 0);
  });

  testWidgets('keeps the gap between the frame and the child', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AssetDropHighlight(
          dragging: true,
          label: 'Drop to upload',
          gap: 6,
          child: SizedBox.expand(key: Key('child')),
        ),
      ),
    );

    final frame = tester.getRect(find.byKey(const Key('asset_drop_highlight')));
    final child = tester.getRect(find.byKey(const Key('child')));
    expect(child.top - frame.top, 6);
    expect(child.left - frame.left, 6);
  });

  testWidgets('says why when the dragged files are turned down', (
    tester,
  ) async {
    await pumpHighlight(tester, dragging: true, rejected: true);

    expect(find.text('Only .ogg files'), findsOneWidget);
    expect(find.byIcon(Icons.block), findsOneWidget);
  });
}
