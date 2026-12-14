import 'package:async_redux/async_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/attribute_actions.dart';
import 'package:stelaris/api/state/actions/block_state_actions.dart';
import 'package:stelaris/api/state/actions/font/font_actions.dart';
import 'package:stelaris/api/state/actions/item_actions.dart';
import 'package:stelaris/api/state/actions/advancement_actions.dart';
import 'package:stelaris/api/state/actions/expression/expression_actions.dart';
import 'package:stelaris/api/state/actions/expression/expression_function_actions.dart';
import 'package:stelaris/api/state/actions/sound/sound_actions.dart';
import 'package:stelaris/api/state/actions/unsaved_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/dispatch_ext.dart';

enum _UnsavedChangesChoice { save, discard, cancel }

/// The action that persists [entry]'s selected model.
ReduxAction<AppState>? saveActionFor(NavigationEntry entry) => switch (entry) {
  NavigationEntry.items => ItemDatabaseUpdate(),
  NavigationEntry.advancements => AdvancementDatabaseUpdate(),
  NavigationEntry.font => FontDatabaseUpdate(),
  NavigationEntry.sound => SoundDatabaseUpdate(),
  NavigationEntry.expression => ExpressionDatabaseUpdate(),
  NavigationEntry.function => ExpressionFunctionDatabaseUpdate(),
  NavigationEntry.attributes => AttributeDatabaseUpdate(),
  NavigationEntry.blockstates => BlockStateDatabaseUpdate(),
};

/// Saves [entry]'s selected model. Returns true only if it was actually
/// persisted; errors are shown the same way the old floating save button
/// showed them. Its fields are already valid, their dialogs only take valid
/// values.
Future<bool> saveUnsavedChanges(
  BuildContext context,
  NavigationEntry entry,
) async {
  final action = saveActionFor(entry);
  if (action == null) return true;

  final (:ok, :error) = await context.dispatchAndCatch(action);
  if (!context.mounted) return false;
  if (error != null) {
    context.showErrorSnackBar(error);
    return false;
  }
  return ok;
}

/// Asks what to do with unsaved edits before navigating away. Returns true
/// if navigation may proceed. Navigation away from a detail page runs it
/// through [detailExitGuard]; the AppBar search calls it itself (to restore
/// the field on cancel), and so does the project switch, which drops the
/// edits before its route changes.
Future<bool> confirmLeaveIfDirty(BuildContext context) async {
  final entry = StoreProvider.state<AppState>(context).unsavedChanges;
  if (entry == null) return true;

  final choice = await showDialog<_UnsavedChangesChoice>(
    context: context,
    builder: (context) => const _UnsavedChangesDialog(),
  );
  if (!context.mounted) return false;

  switch (choice) {
    case _UnsavedChangesChoice.save:
      return saveUnsavedChanges(context, entry);
    case _UnsavedChangesChoice.discard:
      context.dispatch(DiscardUnsavedChangesAction());
      return true;
    case _UnsavedChangesChoice.cancel:
    case null:
      return false;
  }
}

/// The `onExit` of every detail route. Catches ways of leaving that no
/// widget sees — above all the browser's back button on the web, which
/// arrives as a new location and never consults [PopScope]. Exits that
/// already asked (and saved or discarded) find nothing unsaved and pass
/// straight through.
Future<bool> detailExitGuard(BuildContext context, GoRouterState state) =>
    confirmLeaveIfDirty(context);

class _UnsavedChangesDialog extends StatelessWidget {
  const _UnsavedChangesDialog();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.unsaved_dialog_title),
      content: Text(l10n.unsaved_dialog_message),
      actions: [
        TextButton(
          key: const Key('unsaved_dialog_cancel'),
          onPressed: () =>
              Navigator.of(context).pop(_UnsavedChangesChoice.cancel),
          child: Text(l10n.button_cancel),
        ),
        TextButton(
          key: const Key('unsaved_dialog_discard'),
          onPressed: () =>
              Navigator.of(context).pop(_UnsavedChangesChoice.discard),
          child: Text(l10n.button_discard),
        ),
        FilledButton(
          key: const Key('unsaved_dialog_save'),
          onPressed: () =>
              Navigator.of(context).pop(_UnsavedChangesChoice.save),
          child: Text(l10n.button_save),
        ),
      ],
    );
  }
}
