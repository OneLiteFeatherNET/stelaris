import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/base/gate_progress.dart';

void main() {
  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    const MaterialApp(
      home: Scaffold(body: GateProgress(label: 'Opening item…')),
    ),
  );

  testWidgets('shows nothing while the opening is quick', (tester) async {
    await pump(tester);
    await tester.pump(const Duration(milliseconds: 299));

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Opening item…'), findsNothing);
  });

  testWidgets('says what is opening once it takes a moment', (tester) async {
    await pump(tester);
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Opening item…'), findsOneWidget);
  });

  testWidgets('leaves nothing pending when it goes away early', (tester) async {
    await pump(tester);
    await tester.pumpWidget(const SizedBox());

    // A timer still pending here would fail the test.
    await tester.pump(const Duration(seconds: 1));
  });
}
