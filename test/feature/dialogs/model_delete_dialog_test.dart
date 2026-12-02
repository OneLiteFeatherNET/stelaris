import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/base/chips/info_chip.dart';
import 'package:stelaris/feature/dialogs/model_delete_dialog.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';

void main() {
  late int deleteCalls;

  Future<void> pumpDialog(WidgetTester tester, {String? namespacedKey}) {
    deleteCalls = 0;
    return tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ModelDeleteDialog<String>(
            title: 'Delete item',
            name: 'Dark Sword',
            namespacedKey: namespacedKey,
            warning: 'Related data goes too.',
            value: 'value',
            successfully: (_) {
              deleteCalls++;
              return false;
            },
          ),
        ),
      ),
    );
  }

  FilledButton deleteButton(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byType(FilledButton));

  Future<void> typeName(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump();
  }

  group('ModelDeleteDialog', () {
    testWidgets('shows name, key and warning', (tester) async {
      await pumpDialog(tester, namespacedKey: 'stelaris:dark_sword');

      expect(find.text('Delete item'), findsOneWidget);
      expect(find.text('Dark Sword'), findsOneWidget);
      expect(
        find.widgetWithText(InfoChip, 'stelaris:dark_sword'),
        findsOneWidget,
      );
      expect(
        find.text(
          'This action cannot be undone. Related data goes too.',
          findRichText: true,
        ),
        findsOneWidget,
      );
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('hides the key chip without a key', (tester) async {
      await pumpDialog(tester);

      expect(find.byType(InfoChip), findsNothing);
    });

    testWidgets('enables delete only for the exact name', (tester) async {
      await pumpDialog(tester);
      expect(deleteButton(tester).onPressed, isNull);

      await typeName(tester, 'dark sword');
      expect(deleteButton(tester).onPressed, isNull);

      await typeName(tester, ' Dark Sword ');
      expect(deleteButton(tester).onPressed, isNotNull);

      await tester.tap(find.byType(FilledButton));
      await tester.pump();
      expect(deleteCalls, 1);
    });

    testWidgets('enter only deletes with the right name', (tester) async {
      await pumpDialog(tester);

      await typeName(tester, 'wrong');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(deleteCalls, 0);

      await typeName(tester, 'Dark Sword');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(deleteCalls, 1);
    });

    testWidgets('waits for the delete and stays open when it fails', (
      tester,
    ) async {
      final answer = Completer<bool>();
      var popped = false;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                popped =
                    await showDialog<bool>(
                      context: context,
                      builder: (_) => ModelDeleteDialog<String>(
                        title: 'Delete item',
                        name: 'Dark Sword',
                        value: 'value',
                        successfully: (_) => answer.future,
                      ),
                    ) ??
                    false;
              },
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await typeName(tester, 'Dark Sword');

      await tester.tap(find.byType(FilledButton));
      await tester.pump();
      expect(deleteButton(tester).onPressed, isNull, reason: 'busy meanwhile');

      answer.complete(false);
      await tester.pumpAndSettle();
      expect(find.byType(ModelDeleteDialog<String>), findsOneWidget);
      expect(deleteButton(tester).onPressed, isNotNull);
      expect(popped, isFalse);
    });

    testWidgets('closes once the delete went through', (tester) async {
      bool? result;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await showDialog<bool>(
                  context: context,
                  builder: (_) => ModelDeleteDialog<String>(
                    title: 'Delete item',
                    name: 'Dark Sword',
                    value: 'value',
                    successfully: (_) async => true,
                  ),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await typeName(tester, 'Dark Sword');

      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();

      expect(find.byType(ModelDeleteDialog<String>), findsNothing);
      expect(result, isTrue);
    });
  });
}
