import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/api/model/theme/theme_settings.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/util/app_theme.dart';
import 'package:stelaris/util/status_colors.dart';

void main() {
  group('InfoBarFactory Unit Tests', () {
    late InfoBarFactory factory;
    final theme = AppTheme.buildLight(ThemeSettings.defaultSettings());
    final colors = StatusColors.of(theme);

    setUp(() {
      factory = InfoBarFactory();
    });

    test('create method returns a SnackBar with correct default properties', () {
      const String testText = 'Hello World';
      final SnackBar snackBar = factory.create(testText);

      // Check content
      expect(snackBar.content, isA<Text>());
      expect((snackBar.content as Text).data, equals(testText));

      // Check duration
      expect(snackBar.duration, equals(const Duration(seconds: 2)));

      // Check width (default)
      expect(snackBar.width, equals(snackBarWidth)); // Using the const from info_bar.dart

      // Check other properties
      expect(snackBar.behavior, equals(SnackBarBehavior.floating));
    });

    test('create method returns a SnackBar with specified width', () {
      const String testText = 'Custom Width Test';
      const double customWidth = 300;
      final SnackBar snackBar = factory.create(testText, customWidth);

      // Check content
      expect((snackBar.content as Text).data, equals(testText));

      // Check width (custom)
      expect(snackBar.width, equals(customWidth));

      // Check other properties remain as default
      expect(snackBar.duration, equals(const Duration(seconds: 2)));
      expect(snackBar.behavior, equals(SnackBarBehavior.floating));
    });

    test('createInfo returns same SnackBar as create', () {
      const String text = 'Info message';
      final SnackBar snackBar = factory.createInfo(text);

      expect(snackBar.content, isA<Text>());
      expect((snackBar.content as Text).data, equals(text));
      expect(snackBar.width, equals(snackBarWidth));
    });

    test('createSuccess returns a SnackBar in the success color with a check icon', () {
      const String text = 'Saved successfully';
      final SnackBar snackBar = factory.createSuccess(theme, text);

      expect(snackBar.content, isA<Row>());
      expect(snackBar.backgroundColor, equals(colors.success));
      expect(snackBar.behavior, equals(SnackBarBehavior.floating));
      final row = snackBar.content as Row;
      expect(row.children.whereType<Icon>().first.icon, equals(Icons.check_circle_outline));
    });

    test('createSuccess shows its action in the color of its text', () {
      var pressed = false;
      final snackBar = factory.createSuccess(
        theme,
        'Created',
        action: SnackBarAction(label: 'Open', onPressed: () => pressed = true),
      );

      final action = snackBar.action!;
      expect(action.label, 'Open');
      expect(action.textColor, colors.onSuccess);
      action.onPressed();
      expect(pressed, isTrue);
    });

    test('createSuccess keeps the color an action brings', () {
      final snackBar = factory.createSuccess(
        theme,
        'Created',
        action: SnackBarAction(
          label: 'Open',
          textColor: Colors.yellow,
          onPressed: () {},
        ),
      );

      expect(snackBar.action!.textColor, Colors.yellow);
    });

    test('createErrorText returns styled error SnackBar', () {
      const String text = 'Error occurred';
      final SnackBar snackBar = factory.createErrorText(theme, text);

      expect(snackBar.content, isA<Row>());
      expect(snackBar.backgroundColor, equals(theme.colorScheme.error));
      expect(snackBar.behavior, equals(SnackBarBehavior.floating));
      expect(snackBar.duration, equals(const Duration(seconds: 4)));
      expect(snackBar.action, isNull);
    });

    test('createErrorText shows its action in the color of its text', () {
      var pressed = false;
      final snackBar = factory.createErrorText(
        theme,
        'Load failed',
        action: SnackBarAction(
          label: 'Try again',
          onPressed: () => pressed = true,
        ),
      );

      final action = snackBar.action!;
      expect(action.label, 'Try again');
      expect(action.textColor, theme.colorScheme.onError);
      expect(snackBar.persist, isFalse);
      action.onPressed();
      expect(pressed, isTrue);
    });

    test('createWarning returns a SnackBar in the warning color with a warning icon', () {
      const String text = 'Warning occurred';
      final SnackBar snackBar = factory.createWarning(theme, text);

      expect(snackBar.content, isA<Row>());
      expect(snackBar.backgroundColor, equals(colors.warning));
      expect(snackBar.behavior, equals(SnackBarBehavior.floating));
      final row = snackBar.content as Row;
      expect(row.children.whereType<Icon>().first.icon, equals(Icons.warning_amber_rounded));
    });

    test('createError uses the warning color for validation errors and the error color for server errors', () {
      final validationProblem = ProblemDetail.fromJson({
        'title': 'Validation Failed',
        'status': 400,
        'detail': 'Invalid input',
        'code': 'VALIDATION_FAILED',
        'errors': [
          {'field': 'name', 'message': 'Must not be empty'},
        ],
      });

      final SnackBar validationSnackBar = factory.createError(theme, validationProblem);
      expect(validationSnackBar.content, isA<Row>());
      final row = validationSnackBar.content as Row;
      final flexible = row.children.whereType<Flexible>().first;
      final textWidget = flexible.child as Text;
      expect(textWidget.data, contains('Invalid input'));
      expect(textWidget.data, contains('name: Must not be empty'));
      expect(validationSnackBar.backgroundColor, equals(colors.warning));
      expect(row.children.whereType<Icon>().first.icon, equals(Icons.warning_amber_rounded));

      final serverProblem = const ProblemDetail(
        title: 'Server Error',
        status: 500,
        detail: 'Database connection failed',
      );

      final SnackBar serverSnackBar = factory.createError(theme, serverProblem);
      expect(serverSnackBar.backgroundColor, equals(theme.colorScheme.error));
      final serverRow = serverSnackBar.content as Row;
      expect(serverRow.children.whereType<Icon>().first.icon, equals(Icons.error_outline));
    });

    test('follows the dark theme', () {
      final dark = AppTheme.buildDark(ThemeSettings.defaultSettings());
      final darkColors = StatusColors.of(dark);

      expect(
        factory.createSuccess(dark, 'a').backgroundColor,
        darkColors.success,
      );
      expect(
        factory.createWarning(dark, 'a').backgroundColor,
        darkColors.warning,
      );
      expect(
        factory.createErrorText(dark, 'a').backgroundColor,
        dark.colorScheme.error,
      );
      expect(darkColors.success, isNot(colors.success));
    });

    test('draws the icon and the text in the color for the bar', () {
      final row = factory.createSuccess(theme, 'Saved').content as Row;
      final icon = row.children.whereType<Icon>().first;
      final text = row.children.whereType<Flexible>().first.child as Text;

      expect(icon.color, colors.onSuccess);
      expect(text.style?.color, colors.onSuccess);
    });

    test('every snack bar takes its elevation from the theme', () {
      final snackBars = [
        factory.create('a'),
        factory.createInfo('a'),
        factory.createSuccess(theme, 'a'),
        factory.createWarning(theme, 'a'),
        factory.createErrorText(theme, 'a'),
        factory.createError(
          theme,
          const ProblemDetail(title: 'a', status: 500),
        ),
      ];
      for (final snackBar in snackBars) {
        expect(snackBar.elevation, isNull);
      }
    });
  });
}



