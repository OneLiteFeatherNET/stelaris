import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/base/button/delete_icon_button.dart';

void main() {
  Future<ThemeData> pump(
    WidgetTester tester,
    Widget child, {
    Brightness brightness = Brightness.light,
  }) async {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: brightness,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(body: child),
      ),
    );
    return theme;
  }

  /// The color the delete icon is drawn in, its own or the one it inherits.
  Color? drawnColor(WidgetTester tester) {
    final icon = find.byIcon(Icons.delete_forever);
    return tester.widget<Icon>(icon).color ??
        IconTheme.of(tester.element(icon)).color;
  }

  group('DeleteIconButton', () {
    testWidgets('is neutral like the other actions of a card', (tester) async {
      final theme = await pump(tester, DeleteIconButton(onPressed: () {}));

      expect(drawnColor(tester), theme.colorScheme.onSurfaceVariant);
    });
  });

  group('DeleteIcon', () {
    testWidgets('draws in the error color of the theme', (tester) async {
      final theme = await pump(tester, const DeleteIcon());

      expect(drawnColor(tester), theme.colorScheme.error);
    });

    testWidgets('follows the dark theme', (tester) async {
      final theme = await pump(
        tester,
        const DeleteIcon(),
        brightness: Brightness.dark,
      );

      expect(drawnColor(tester), theme.colorScheme.error);
    });
  });
}
