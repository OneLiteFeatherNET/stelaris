import 'package:async_redux/async_redux.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/command_palette/command_panel.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../../support/palette.dart';

void main() {
  testWidgets('copies the link to the detail page shown', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final store = Store<AppState>(
      initialState: const AppState(
        selectedItem: ItemModel(uiName: 'Diamond Sword', id: 'i1'),
      ),
    );
    await pumpPaletteShell(
      tester,
      store,
      pages: palettePages(),
      at: '/items/i1',
    );
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    await pressCtrlK(tester);
    await typeInPalette(tester, '>copy link');
    await pressKey(tester, LogicalKeyboardKey.enter);

    expect(find.byType(CommandPanel), findsNothing);
    expect(copied, endsWith('/items/i1'));
    expect(find.text(l10n.snackbar_link_copied), findsOneWidget);
  });
}
