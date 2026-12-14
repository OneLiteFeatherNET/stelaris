import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/unsaved_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/dialogs/model_delete_dialog.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/page_navigation.dart';

/// Asks to confirm deleting [model] by typing its [name], then deletes it.
///
/// The one delete flow for a whole model, shared by the detail page's header
/// and the command palette so the two cannot drift apart. With
/// [returnToList], a confirmed delete ends on [entry]'s list - for callers on
/// the deleted model's own detail page. Resolves to whether it was deleted.
Future<bool> confirmAndDeleteModel<E>(
  BuildContext context, {
  required NavigationEntry entry,
  required String title,
  required String name,
  required String namespacedKey,
  required E model,
  required ReduxAction<AppState> Function(E model) removeAction,
  String? warning,
  bool returnToList = false,
}) async {
  final bool? deleted = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => ModelDeleteDialog<E>(
      title: title,
      name: name,
      value: model,
      namespacedKey: namespacedKey,
      warning: warning,
      successfully: (value) async {
        final deleted = await context.dispatchDelete(removeAction(value));
        // Pending edits of a deleted model are moot - drop them so leaving
        // doesn't ask about them. A failed delete keeps them.
        if (deleted && context.mounted) {
          context.dispatch(DiscardUnsavedChangesAction());
        }
        return deleted;
      },
    ),
  );
  if (deleted == true && returnToList && context.mounted) {
    context.goToPage(entry.route);
  }
  return deleted == true;
}
