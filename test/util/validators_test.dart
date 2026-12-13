import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/util/constants.dart';
import 'package:stelaris/util/validators.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  group('Validators.adventureKeyPart', () {
    final validator = Validators.adventureKeyPart(l10n);

    test('valid keys return null', () {
      expect(validator('ruby_sword'), isNull);
      expect(validator('sword'), isNull);
      expect(validator('item/weapon/sword'), isNull);
      expect(validator('magic.wand'), isNull);
      expect(validator('item-1'), isNull);
      expect(validator('path/to/my-item_v2.0'), isNull);
    });

    test('empty or whitespace returns required message', () {
      expect(validator(''), 'Key is required');
      expect(validator('   '), 'Key is required');
      expect(validator(null), 'Key is required');
    });

    test('uppercase letters are rejected with descriptive message', () {
      expect(validator('Ruby_sword'), 'Uppercase letters are not allowed');
      expect(validator('SWORD'), 'Uppercase letters are not allowed');
    });

    test('spaces are rejected', () {
      expect(validator('ruby sword'), 'Spaces are not allowed');
    });

    test('colons are rejected in key part', () {
      expect(validator('minecraft:sword'), 'Colons (:) are not allowed in the key part');
      expect(validator(':sword'), 'Colons (:) are not allowed in the key part');
    });

    test('double dots are rejected', () {
      expect(validator('item..sword'), 'Double dots (..) are not allowed');
    });

    test('disallowed characters return invalid message', () {
      expect(validator('sword!'), contains('Invalid key'));
      expect(validator('item#1'), contains('Invalid key'));
      expect(validator('item@test'), contains('Invalid key'));
    });

    test('non-detailed validator returns invalid message or required message', () {
      final nonDetailed = Validators.adventureKeyPart(l10n, detailed: false);
      expect(nonDetailed(''), 'Key is required');
      expect(nonDetailed('Ruby_sword'), contains('Invalid key'));
      expect(nonDetailed('ruby_sword'), isNull);
    });
  });

  group('Validators.enchantmentLevel', () {
    test('levels up to the max level are valid', () {
      expect(Validators.enchantmentLevel(l10n, value: '1', maxLevel: 5), isNull);
      expect(Validators.enchantmentLevel(l10n, value: '5', maxLevel: 5), isNull);
    });

    test('levels above the max level are rejected unless unsafe', () {
      expect(
        Validators.enchantmentLevel(l10n, value: '6', maxLevel: 5),
        'The maximum is 5',
      );
      expect(
        Validators.enchantmentLevel(l10n, value: '6', maxLevel: 5, unsafe: true),
        isNull,
      );
    });

    test('unsafe levels are limited to the range of a short', () {
      expect(
        Validators.enchantmentLevel(
          l10n,
          value: '$maxEnchantmentLevel',
          maxLevel: 5,
          unsafe: true,
        ),
        isNull,
      );
      expect(
        Validators.enchantmentLevel(
          l10n,
          value: '${maxEnchantmentLevel + 1}',
          maxLevel: 5,
          unsafe: true,
        ),
        'The maximum is $maxEnchantmentLevel',
      );
    });

    test('empty and invalid input is rejected', () {
      expect(
        Validators.enchantmentLevel(l10n, value: null, maxLevel: 5),
        'Please enter a level',
      );
      expect(
        Validators.enchantmentLevel(l10n, value: ' ', maxLevel: 5),
        'Please enter a level',
      );
      expect(
        Validators.enchantmentLevel(l10n, value: 'abc', maxLevel: 5),
        'Please enter a valid number',
      );
    });
  });

  group('Validators.minimum', () {
    final validator = Validators.minimum(l10n, 1);

    test('numbers at or above the minimum pass', () {
      expect(validator('1'), isNull);
      expect(validator('16'), isNull);
    });

    test('numbers below the minimum are rejected', () {
      expect(validator('0'), 'The minimum is 1');
      expect(validator('-3'), 'The minimum is 1');
    });

    test('empty and invalid input is rejected', () {
      expect(validator(null), 'Please enter a valid number');
      expect(validator(''), 'Please enter a valid number');
      expect(validator('abc'), 'Please enter a valid number');
    });
  });

  group('Validators.maximum', () {
    final validator = Validators.maximum(l10n, 8);

    test('numbers at or below the maximum pass', () {
      expect(validator('8'), isNull);
      expect(validator('0'), isNull);
      expect(validator('-3'), isNull);
    });

    test('numbers above the maximum are rejected', () {
      expect(validator('9'), 'The maximum is 8');
    });

    test('empty and invalid input is rejected', () {
      expect(validator(null), 'Please enter a valid number');
      expect(validator('-'), 'Please enter a valid number');
      expect(validator('abc'), 'Please enter a valid number');
    });
  });

  group('Validators.decimal', () {
    final validator = Validators.decimal(l10n);

    test('whole, decimal and negative numbers pass', () {
      expect(validator('0'), isNull);
      expect(validator('0.08'), isNull);
      expect(validator('-1024'), isNull);
    });

    test('empty and invalid input is rejected', () {
      expect(validator(null), 'Please enter a valid number');
      expect(validator(''), 'Please enter a valid number');
      expect(validator('-'), 'Please enter a valid number');
      expect(validator('abc'), 'Please enter a valid number');
    });
  });

  group('Validators.decimalBetween', () {
    test('a number within the bounds returns null', () {
      final validator = Validators.decimalBetween(l10n, min: -1, max: 2.5);
      expect(validator('-1'), isNull);
      expect(validator('0.5'), isNull);
      expect(validator(' 2.5 '), isNull);
    });

    test('a bound left out is not checked', () {
      expect(Validators.decimalBetween(l10n, min: 1)('1000'), isNull);
      expect(Validators.decimalBetween(l10n, max: 1)('-1000'), isNull);
    });

    test('anything but a number is rejected', () {
      final validator = Validators.decimalBetween(l10n, min: 0, max: 1);
      expect(validator('abc'), l10n.validation_number_invalid);
      expect(validator(''), l10n.validation_number_invalid);
      expect(validator(null), l10n.validation_number_invalid);
    });

    test('without messages, the general bound errors are given', () {
      final validator = Validators.decimalBetween(l10n, min: 1, max: 2.5);
      expect(validator('0'), 'The minimum is 1');
      expect(validator('3'), 'The maximum is 2.5');
    });

    test('given messages word the errors and get the formatted bound', () {
      final validator = Validators.decimalBetween(
        l10n,
        min: 1,
        max: 2.5,
        minMessage: (min) => 'below $min',
        maxMessage: (max) => 'above $max',
      );
      expect(validator('0'), 'below 1');
      expect(validator('3'), 'above 2.5');
    });
  });

  group('Validators.positive', () {
    final validator = Validators.positive(l10n);

    test('numbers greater than zero pass', () {
      expect(validator('1'), isNull);
      expect(validator('0.5'), isNull);
      expect(validator('1024'), isNull);
    });

    test('zero and negative numbers are rejected', () {
      expect(validator('0'), 'Enter a number greater than 0');
      expect(validator('-1'), 'Enter a number greater than 0');
    });

    test('empty and invalid input is rejected', () {
      expect(validator(null), 'Please enter a valid number');
      expect(validator(''), 'Please enter a valid number');
      expect(validator('abc'), 'Please enter a valid number');
    });
  });

  group('Validators.maxLength', () {
    final validator = Validators.maxLength(l10n, 5);

    test('accepts text up to the limit and empty text', () {
      expect(validator('abcde'), isNull);
      expect(validator(''), isNull);
      expect(validator(null), isNull);
    });

    test('rejects longer text with the limit in the message', () {
      expect(validator('abcdef'), 'At most 5 characters');
    });

    test('counts an emoji as two characters like the backend', () {
      expect(validator('abc😀'), isNull);
      expect(validator('abcd😀'), 'At most 5 characters');
    });
  });

  group('Validators.fontLine', () {
    final validator = Validators.fontLine(l10n);

    test('code points of the Private Use Area pass', () {
      expect(validator('E000'), isNull);
      expect(validator('E000 F8FF F0000 10FFFD'), isNull);
    });

    test('blank input returns the required message', () {
      expect(validator(null), l10n.validation_codepoint_required);
      expect(validator('  '), l10n.validation_codepoint_required);
    });

    test('malformed hex returns the invalid message', () {
      expect(validator('E00'), l10n.validation_codepoint_invalid);
      expect(validator('E000 G000'), l10n.validation_codepoint_invalid);
    });

    test('a code point outside the Private Use Area is rejected', () {
      expect(validator('0041'), l10n.validation_codepoint_private_use);
      expect(validator('E000 0000'), l10n.validation_codepoint_private_use);
    });

    test('a line longer than its column is rejected', () {
      final fits = List.filled(255, 'E000').join(' ');
      final tooLong = List.filled(128, 'F0000').join(' ');

      expect(validator(fits), isNull);
      expect(validator(tooLong), l10n.validation_font_line_too_long(255));
    });
  });
}
