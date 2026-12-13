import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

/// The colors of success and warning, which the color scheme lacks; errors
/// take the scheme's own error color.
///
/// Green and amber are first harmonized with the scheme's primary color, so
/// they lean a little towards the chosen color, then turned into a scheme of
/// the same brightness: dark text on a light color in the dark theme, light
/// text on a dark color in the light one.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
  });

  /// The status colors that go with [scheme].
  factory StatusColors.from(ColorScheme scheme) {
    final success = _schemeFor(_green, scheme);
    final warning = _schemeFor(_amber, scheme);
    return StatusColors(
      success: success.primary,
      onSuccess: success.onPrimary,
      warning: warning.primary,
      onWarning: warning.onPrimary,
    );
  }

  /// The status colors of [theme], or ones made from its color scheme when
  /// it has none, e.g. in a test.
  static StatusColors of(ThemeData theme) =>
      theme.extension<StatusColors>() ?? StatusColors.from(theme.colorScheme);

  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;

  static const Color _green = Color(0xFF2E7D32);
  static const Color _amber = Color(0xFFFF8F00);

  static ColorScheme _schemeFor(Color color, ColorScheme scheme) {
    final harmonized = Color(
      Blend.harmonize(color.toARGB32(), scheme.primary.toARGB32()),
    );
    return ColorScheme.fromSeed(
      seedColor: harmonized,
      brightness: scheme.brightness,
    );
  }

  @override
  StatusColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
  }) => StatusColors(
    success: success ?? this.success,
    onSuccess: onSuccess ?? this.onSuccess,
    warning: warning ?? this.warning,
    onWarning: onWarning ?? this.onWarning,
  );

  @override
  StatusColors lerp(StatusColors? other, double t) {
    if (other == null) return this;
    return StatusColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is StatusColors &&
      other.success == success &&
      other.onSuccess == onSuccess &&
      other.warning == warning &&
      other.onWarning == onWarning;

  @override
  int get hashCode => Object.hash(success, onSuccess, warning, onWarning);
}
