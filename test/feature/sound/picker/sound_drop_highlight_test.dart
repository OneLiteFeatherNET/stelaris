import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/sound/picker/sound_drop_highlight.dart';
import 'package:stelaris/feature/sound/picker/sound_picker.dart';

void main() {
  Future<void> pumpHighlight(
    WidgetTester tester, {
    required bool dragging,
    bool rejected = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: SoundDropHighlight(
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
          of: find.byKey(const Key('sound_drop_highlight')),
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

  testWidgets('says why when the dragged files are turned down', (
    tester,
  ) async {
    await pumpHighlight(tester, dragging: true, rejected: true);

    expect(find.text('Only .ogg files'), findsOneWidget);
    expect(find.byIcon(Icons.block), findsOneWidget);
  });

  test('takes the types a .ogg file is dragged as', () {
    expect(acceptsSoundType('audio/ogg'), isTrue);
    expect(acceptsSoundType('video/ogg'), isTrue);
    expect(acceptsSoundType('application/ogg'), isTrue);
    expect(acceptsSoundType('image/png'), isFalse);
    expect(acceptsSoundType('text/plain'), isFalse);
  });
}
