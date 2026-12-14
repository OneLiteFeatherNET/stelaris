import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/status_colors.dart';

const double snackBarWidth = 550;

/// The [InfoBarFactory] class is a factory class that creates [SnackBar]s
/// for information, success, and error feedback.
class InfoBarFactory {
  static final InfoBarFactory _reference = InfoBarFactory._internal();

  InfoBarFactory._internal();

  factory InfoBarFactory() {
    return _reference;
  }

  /// Creates a standard neutral info [SnackBar] with the given text and width.
  SnackBar create(String text, [double width = snackBarWidth]) {
    return SnackBar(
      content: Text(text),
      duration: const Duration(seconds: 2),
      width: width,
      behavior: SnackBarBehavior.floating,
    );
  }

  /// Semantic alias for creating a standard info [SnackBar].
  SnackBar createInfo(String text, [double width = snackBarWidth]) =>
      create(text, width);

  /// Creates a success [SnackBar] in the success color of [theme], with a
  /// check icon.
  SnackBar createSuccess(
    ThemeData theme,
    String text, {
    double width = snackBarWidth,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    final colors = StatusColors.of(theme);
    return _status(
      icon: Icons.check_circle_outline,
      text: text,
      background: colors.success,
      foreground: colors.onSuccess,
      width: width,
      duration: duration,
      action: action,
    );
  }

  /// A floating [SnackBar] with [icon] and [text] in [foreground] on
  /// [background], and [action] as its button when given.
  static SnackBar _status({
    required IconData icon,
    required String text,
    required Color background,
    required Color foreground,
    required double width,
    required Duration duration,
    SnackBarAction? action,
  }) {
    return SnackBar(
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: foreground, size: 20),
          const SizedBox(width: 10),
          Flexible(
            child: Text(text, style: TextStyle(color: foreground)),
          ),
        ],
      ),
      backgroundColor: background,
      action: action == null ? null : _onColored(action, foreground),
      // A button would otherwise keep the bar up until it is dismissed.
      persist: false,
      duration: duration,
      width: width,
      behavior: SnackBarBehavior.floating,
    );
  }

  /// [action] in [foreground] unless it brings its own color: the theme's
  /// action color is a light tint that doesn't stand out on the bar.
  static SnackBarAction _onColored(SnackBarAction action, Color foreground) =>
      SnackBarAction(
        key: action.key,
        label: action.label,
        onPressed: action.onPressed,
        textColor: action.textColor ?? foreground,
        disabledTextColor: action.disabledTextColor,
        backgroundColor: action.backgroundColor,
        disabledBackgroundColor: action.disabledBackgroundColor,
      );

  /// Creates a [SnackBar] displaying the given [ProblemDetail].
  ///
  /// Uses the warning color of [theme] for validation errors and client input
  /// issues (400, 409), and its error color for server and connection
  /// failures (5xx, timeouts).
  SnackBar createError(
    ThemeData theme,
    ProblemDetail problem, [
    double width = snackBarWidth,
  ]) {
    final message = problem.displayMessage;
    final hasValidationErrors = problem.errors.isNotEmpty;

    final String textToDisplay;
    if (hasValidationErrors) {
      final errorsList =
          problem.errors.map((e) => '• ${e.field}: ${e.message}').join('\n');
      textToDisplay = '$message\n$errorsList';
    } else if (problem.code != null &&
        problem.code!.isNotEmpty &&
        problem.code != 'UNKNOWN_ERROR') {
      textToDisplay = '$message (${problem.code})';
    } else {
      textToDisplay = message;
    }

    if (problem.isValidationError) {
      return createWarning(theme, textToDisplay, width: width);
    }
    return createErrorText(theme, textToDisplay, width: width);
  }

  /// Creates a warning [SnackBar] in the warning color of [theme], with a
  /// warning icon.
  SnackBar createWarning(
    ThemeData theme,
    String text, {
    double width = snackBarWidth,
    Duration duration = const Duration(seconds: 4),
  }) {
    final colors = StatusColors.of(theme);
    return _status(
      icon: Icons.warning_amber_rounded,
      text: text,
      background: colors.warning,
      foreground: colors.onWarning,
      width: width,
      duration: duration,
    );
  }

  /// Creates an error [SnackBar] in the error color of [theme], with an
  /// error icon, and [action] as its button when given, e.g. to try again.
  SnackBar createErrorText(
    ThemeData theme,
    String text, {
    double width = snackBarWidth,
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
  }) {
    return _status(
      icon: Icons.error_outline,
      text: text,
      background: theme.colorScheme.error,
      foreground: theme.colorScheme.onError,
      width: width,
      duration: duration,
      action: action,
    );
  }
}

/// Convenience extensions on [BuildContext] for showing feedback snackbars.
extension ScaffoldMessengerContextExtension on BuildContext {
  /// Shows a floating success [SnackBar] in the success color with a check
  /// icon, and [action] as its button when given.
  void showSuccessSnackBar(
    String text, {
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(InfoBarFactory().createSuccess(
          Theme.of(this),
          text,
          action: action,
          duration: duration,
        ));
  }

  /// Shows a floating warning [SnackBar] in the warning color with a
  /// warning icon.
  void showWarningSnackBar(String text) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(InfoBarFactory().createWarning(Theme.of(this), text));
  }

  /// Shows a floating info [SnackBar].
  void showInfoSnackBar(String text) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(InfoBarFactory().create(text));
  }

  /// Shows a floating error [SnackBar], converting [error] into a [ProblemDetail] if needed.
  void showErrorSnackBar(Object error) {
    final ProblemDetail problem;
    if (error is ProblemDetail) {
      problem = error;
    } else if (error is DioException) {
      problem = ProblemDetail.fromDioException(error);
    } else {
      problem = ProblemDetail(
        title: l10n.error_title,
        status: 500,
        detail: error.toString(),
      );
    }

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(InfoBarFactory().createError(Theme.of(this), problem));
  }
}
