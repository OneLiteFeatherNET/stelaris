import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/settings/settings_end_tile.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris/l10n/app_localizations_en.dart';
import 'package:stelaris/util/stelaris_icons.dart';

/// English, with a footer that leaves the heart out, as a translation might.
class _NoHeartLocalizations extends AppLocalizationsEn {
  @override
  // The name comes from the ARB key.
  // ignore: non_constant_identifier_names
  String settings_end_tile_footer(String year, String heart) =>
      '© $year Onelitefeather';
}

class _NoHeartDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _NoHeartDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(_NoHeartLocalizations());

  @override
  bool shouldReload(_NoHeartDelegate old) => false;
}

void main() {
  group('SettingsEndTile Widget Tests', () {
    Future<void> pumpTile(WidgetTester tester, Clock clock) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SettingsEndTile(clock: clock)),
        ),
      );
    }

    testWidgets('shows the year of the clock', (tester) async {
      await pumpTile(tester, Clock.fixed(DateTime(2042, 6, 15)));

      expect(find.textContaining('© 2042 Onelitefeather'), findsOneWidget);
    });

    testWidgets('credits the team', (tester) async {
      await pumpTile(tester, Clock.fixed(DateTime(2031)));

      expect(find.textContaining('Made with'), findsOneWidget);
      expect(find.textContaining('by the team'), findsOneWidget);
    });

    testWidgets('draws the heart as an icon, not as a text glyph', (
      tester,
    ) async {
      await pumpTile(tester, Clock.fixed(DateTime(2031)));

      final heart = tester.widget<Icon>(
        find.byKey(const Key('settings_end_tile_heart')),
      );
      expect(heart.icon, StelarisIcons.heart);
      expect(heart.color, Colors.red);
      expect(find.textContaining('❤'), findsNothing);
      expect(find.textContaining('\u0000'), findsNothing);
    });

    testWidgets('shows a footer without the heart placeholder', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: [
            const _NoHeartDelegate(),
            ...appLocalizationsDelegates.skip(1),
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SettingsEndTile(clock: Clock.fixed(DateTime(2031))),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.textContaining('© 2031 Onelitefeather'), findsOneWidget);
      expect(find.byKey(const Key('settings_end_tile_heart')), findsNothing);
    });
  });
}
