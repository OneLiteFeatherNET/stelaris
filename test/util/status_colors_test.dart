import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/model/theme/theme_settings.dart';
import 'package:stelaris/util/app_theme.dart';
import 'package:stelaris/util/status_colors.dart';

/// The WCAG contrast ratio of two colors.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final (light, dark) = la > lb ? (la, lb) : (lb, la);
  return (light + 0.05) / (dark + 0.05);
}

void main() {
  ThemeData light([Color seed = Colors.blue]) => AppTheme.buildLight(
    ThemeSettings.defaultSettings().copyWith(primaryColor: seed),
  );
  ThemeData dark([Color seed = Colors.blue]) => AppTheme.buildDark(
    ThemeSettings.defaultSettings().copyWith(primaryColor: seed),
  );

  test('the app themes carry the status colors', () {
    expect(light().extension<StatusColors>(), isNotNull);
    expect(dark().extension<StatusColors>(), isNotNull);
  });

  test('reads like green and amber', () {
    final colors = StatusColors.of(light());

    expect(HSLColor.fromColor(colors.success).hue, inInclusiveRange(90, 170));
    expect(HSLColor.fromColor(colors.warning).hue, inInclusiveRange(20, 60));
  });

  test('the text on each color is readable, light and dark', () {
    for (final theme in [light(), dark()]) {
      final colors = StatusColors.of(theme);
      expect(
        _contrast(colors.success, colors.onSuccess),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrast(colors.warning, colors.onWarning),
        greaterThanOrEqualTo(4.5),
      );
    }
  });

  test('the dark theme gets lighter colors than the light one', () {
    expect(
      StatusColors.of(dark()).success.computeLuminance(),
      greaterThan(StatusColors.of(light()).success.computeLuminance()),
    );
  });

  test('leans towards the chosen color', () {
    expect(
      StatusColors.of(light(Colors.pink)).success,
      isNot(StatusColors.of(light(Colors.teal)).success),
    );
  });

  test('a theme without them still gets status colors', () {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
    );

    expect(StatusColors.of(theme), StatusColors.from(theme.colorScheme));
  });
}
