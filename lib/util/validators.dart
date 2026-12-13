import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/util/constants.dart';
import 'package:stelaris/util/font_part.dart';
import 'package:stelaris/util/functions.dart';

typedef FormValidator<T> = String? Function(T? value);

/// Utility class providing reusable form validation rules.
///
/// Validators have no `BuildContext`, so the messages come in through the
/// [AppLocalizations] passed to them (usually `context.l10n`).
class Validators {
  Validators._();

  /// Validates that a string is not null, empty or only whitespace.
  static FormValidator<String> required(String message) {
    return (value) {
      if (value == null || value.trim().isEmpty) {
        return message;
      }
      return null;
    };
  }

  /// Validates that a string matches the given [regex].
  /// Empty/null values are skipped so they can be handled by [required] if needed.
  static FormValidator<String> pattern(RegExp regex, String message) {
    return (value) {
      if (value == null || value.trim().isEmpty) return null;
      if (!regex.hasMatch(value.trim())) {
        return message;
      }
      return null;
    };
  }

  /// Validates that a string has at most [max] characters. Counts UTF-16 code
  /// units like the backend's `@Size` does, so an emoji counts as two.
  ///
  /// Unlike `maxLength` on a field, it doesn't cut longer text, e.g. a pasted
  /// URL stays whole and the error asks to shorten it.
  static FormValidator<String> maxLength(AppLocalizations l10n, int max) {
    return (value) {
      if (value == null || value.length <= max) return null;
      return l10n.validation_max_length(max);
    };
  }

  /// Combines multiple [FormValidator]s in sequential order.
  /// Stops and returns the error of the first failing validator.
  static FormValidator<String> compose(List<FormValidator<String>> validators) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }

  /// Validates a font line typed as hex code points like `E000 E001`.
  ///
  /// Every code point must lie in the Unicode Private Use Area and the line
  /// must fit into [maxFontLineLength] UTF-16 code units, as the backend
  /// requires.
  static FormValidator<String> fontLine(AppLocalizations l10n) {
    return (value) {
      if (value == null || value.trim().isEmpty) {
        return l10n.validation_codepoint_required;
      }
      final codePoints = parseCodePoints(value);
      if (codePoints == null) return l10n.validation_codepoint_invalid;
      if (!codePoints.every(isFontPart)) {
        return l10n.validation_codepoint_private_use;
      }
      if (String.fromCharCodes(codePoints).length > maxFontLineLength) {
        return l10n.validation_font_line_too_long(maxFontLineLength);
      }
      return null;
    };
  }

  /// Validates only the namespace part of an Adventure key (the left part before the colon).
  /// Slashes (/), colons (:), double dots (..), uppercase letters, and spaces are not allowed.
  ///
  /// Examples of valid namespaces: `my_project`, `project-name`, `custom.addon_1`
  static FormValidator<String> adventureNamespace(
    AppLocalizations l10n, {
    bool detailed = true,
  }) {
    final requiredMessage = l10n.validation_namespace_required;
    final invalidMessage = l10n.validation_namespace_invalid;
    if (!detailed) {
      return compose([
        required(requiredMessage),
        pattern(adventureNamespacePattern, invalidMessage),
      ]);
    }

    return (value) {
      if (value == null || value.trim().isEmpty) {
        return requiredMessage;
      }

      final text = value.trim();

      if (text.contains('..')) {
        return l10n.validation_no_double_dots;
      }
      if (text.contains(':')) {
        return l10n.validation_namespace_no_colon;
      }
      if (text.contains('/')) {
        return l10n.validation_namespace_no_slash;
      }
      if (text.contains(RegExp(r'[A-Z]'))) {
        return l10n.validation_no_uppercase;
      }
      if (text.contains(' ')) {
        return l10n.validation_no_spaces;
      }
      if (!adventureNamespacePattern.hasMatch(text)) {
        return invalidMessage;
      }

      return null;
    };
  }

  /// Validates only the key/value part of an Adventure key (the right part after the colon).
  /// Slashes (/), underscores (_), hyphens (-), and dots (.) are allowed.
  /// Colons (:), double dots (..), uppercase letters, and spaces are not allowed.
  ///
  /// Examples of valid keys: `ruby_sword`, `item/weapon/sword`, `magic.wand`
  static FormValidator<String> adventureKeyPart(
    AppLocalizations l10n, {
    bool detailed = true,
  }) {
    final requiredMessage = l10n.validation_key_required;
    final invalidMessage = l10n.validation_key_part_invalid;
    if (!detailed) {
      return compose([
        required(requiredMessage),
        pattern(adventureKeyPartPattern, invalidMessage),
      ]);
    }

    return (value) {
      if (value == null || value.trim().isEmpty) {
        return requiredMessage;
      }

      final text = value.trim();

      if (text.contains('..')) {
        return l10n.validation_no_double_dots;
      }
      if (text.contains(':')) {
        return l10n.validation_key_part_no_colon;
      }
      if (text.contains(RegExp(r'[A-Z]'))) {
        return l10n.validation_no_uppercase;
      }
      if (text.contains(' ')) {
        return l10n.validation_no_spaces;
      }
      if (!adventureKeyPartPattern.hasMatch(text)) {
        return invalidMessage;
      }

      return null;
    };
  }

  /// Validates that a string is a whole number of at least [min].
  static FormValidator<String> minimum(AppLocalizations l10n, int min) {
    return (value) {
      final number = int.tryParse(value?.trim() ?? '');
      if (number == null) {
        return l10n.validation_number_invalid;
      }
      if (number < min) {
        return l10n.validation_minimum(min);
      }
      return null;
    };
  }

  /// Validates that a string is a whole number of at most [max].
  static FormValidator<String> maximum(AppLocalizations l10n, int max) {
    return (value) {
      final number = int.tryParse(value?.trim() ?? '');
      if (number == null) {
        return l10n.validation_number_invalid;
      }
      if (number > max) {
        return l10n.validation_maximum(max);
      }
      return null;
    };
  }

  /// Validates that a string is a number, decimal and negative ones included.
  static FormValidator<String> decimal(AppLocalizations l10n) {
    return (value) {
      if (double.tryParse(value?.trim() ?? '') == null) {
        return l10n.validation_number_invalid;
      }
      return null;
    };
  }

  /// Validates that a string is a number greater than zero, decimal ones
  /// included.
  static FormValidator<String> positive(AppLocalizations l10n) {
    return (value) {
      final number = double.tryParse(value?.trim() ?? '');
      if (number == null) {
        return l10n.validation_number_invalid;
      }
      if (number <= 0) {
        return l10n.validation_positive;
      }
      return null;
    };
  }

  /// Validates that a string is a number of at least [min] and at most
  /// [max], decimal and negative ones included. A bound left out is not
  /// checked.
  ///
  /// [minMessage] and [maxMessage] word the error for a bound taken from
  /// another field, so it names that field; they get the formatted bound.
  static FormValidator<String> decimalBetween(
    AppLocalizations l10n, {
    double? min,
    double? max,
    String Function(String min)? minMessage,
    String Function(String max)? maxMessage,
  }) {
    return (value) {
      final number = double.tryParse(value?.trim() ?? '');
      if (number == null) {
        return l10n.validation_number_invalid;
      }
      if (min != null && number < min) {
        return (minMessage ?? l10n.validation_decimal_minimum)(
          formatDecimal(min),
        );
      }
      if (max != null && number > max) {
        return (maxMessage ?? l10n.validation_decimal_maximum)(
          formatDecimal(max),
        );
      }
      return null;
    };
  }

  /// Validates an enchantment level input against [maxLevel].
  /// When [unsafe] is true, the max-level constraint is skipped, but the level
  /// is still limited to [maxEnchantmentLevel] (the range of a short).
  static String? enchantmentLevel(
    AppLocalizations l10n, {
    required String? value,
    required int maxLevel,
    bool unsafe = false,
  }) {
    if (value == null || value.trim().isEmpty) {
      return l10n.validation_level_required;
    }
    final level = int.tryParse(value);
    if (level == null) {
      return l10n.validation_number_invalid;
    }
    if (!unsafe && level > maxLevel) {
      return l10n.validation_maximum(maxLevel);
    }
    if (level > maxEnchantmentLevel) {
      return l10n.validation_maximum(maxEnchantmentLevel);
    }
    return null;
  }
}
