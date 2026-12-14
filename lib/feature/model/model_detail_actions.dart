import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/base/button/delete_icon_button.dart';
import 'package:stelaris/feature/base/page_header.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/feature/base/unsaved/unsaved_changes_guard.dart';
import 'package:stelaris/feature/dialogs/model_info_dialog.dart';
import 'package:stelaris/feature/dialogs/notes_view_dialog.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_page.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/util/constants.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/notes.dart';
import 'package:stelaris/feature/model/model_delete.dart';
import 'package:stelaris/util/share/share_link.dart';

/// The Notes / Info / Delete / Save actions of a detail page's [PageHeader].
/// Notes only appear when [readNotes] is given, Delete only when
/// [removeAction] is given, Save only on [tabs] that don't save on their
/// own. Opens
/// the same dialogs as a grid card's menu, so both places stay in sync.
///
/// The model is read from the store when an action is pressed (via
/// [selectModel]) rather than passed in, so the header doesn't rebuild on
/// every keystroke in the form below it.
class ModelDetailActions<E extends DataModel> extends StatelessWidget {
  const ModelDetailActions({
    required this.entry,
    required this.selectModel,
    required this.nameSelector,
    required this.keySelector,
    this.deleteTitle,
    this.removeAction,
    this.deleteWarning,
    this.readNotes,
    this.namespace,
    this.tabs,
    super.key,
  });

  final NavigationEntry entry;
  final E? Function(AppState state) selectModel;
  final ModelNameSelector<E> nameSelector;
  final ModelKeySelector<E> keySelector;
  /// The title of the delete dialog, needed with [removeAction].
  final String? deleteTitle;
  final String? deleteWarning;

  /// Removes the model. Null leaves Delete out of the header; the model is
  /// then deleted from the overview only.
  final ReduxAction<AppState> Function(E model)? removeAction;
  /// Returns the model's internal notes, shown read-only — they are edited
  /// from the overview, see [NotesViewDialog].
  final String? Function(E model)? readNotes;

  /// The namespace in front of [keySelector]'s key, the project key when
  /// null. A model whose key lies outside the project, e.g. the block of a
  /// blockstate, names its own.
  final String? namespace;

  /// The page's tabs, when it has any. Save is left out while a tab that
  /// saves on its own ([DetailTab.autoSave]) is selected, which needs a
  /// [DefaultTabController] above the header.
  final List<DetailTab>? tabs;

  String _namespacedKey(AppState state, E model) =>
      '${namespace ?? state.selectedProject?.key ?? ''}:${keySelector(model)}';

  /// The tab shown now, which a copied link opens on. The address names
  /// only the tab the page was opened on, so it is read from the tabs.
  DetailTab? _currentTab(BuildContext context) {
    final List<DetailTab>? tabs = this.tabs;
    final int? index = DefaultTabController.maybeOf(context)?.index;
    if (tabs == null || index == null || index >= tabs.length) return null;
    return tabs[index];
  }

  void _openInfo(BuildContext context) {
    final state = StoreProvider.state<AppState>(context, notify: false);
    final model = selectModel(state);
    if (model == null) return;
    showDialog(
      context: context,
      builder: (context) => ModelInfoDialog(
        name: nameSelector(model),
        namespacedKey: _namespacedKey(state, model),
        id: model.id,
        creationDate: model.creationDate,
        modificationDate: model.modificationDate,
      ),
    );
  }

  void _openNotes(BuildContext context, String? Function(E) readNotes) {
    final model = selectModel(
      StoreProvider.state<AppState>(context, notify: false),
    );
    final notes = model == null ? null : readNotes(model)?.trim();
    if (model == null || notes == null || notes.isEmpty) return;
    showDialog<void>(
      context: context,
      builder: (_) => NotesViewDialog(name: nameSelector(model), notes: notes),
    );
  }

  Future<void> _openDelete(
    BuildContext context,
    ReduxAction<AppState> Function(E model) removeAction,
  ) async {
    final state = StoreProvider.state<AppState>(context, notify: false);
    final model = selectModel(state);
    if (model == null) return;
    await confirmAndDeleteModel<E>(
      context,
      entry: entry,
      title: deleteTitle ?? '',
      name: nameSelector(model),
      namespacedKey: _namespacedKey(state, model),
      model: model,
      removeAction: removeAction,
      warning: deleteWarning,
      returnToList: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (readNotes case final readNotes?) ...[
          StoreConnector<AppState, bool>(
            // Only rebuilds when notes appear or disappear, not per keystroke.
            converter: (store) {
              final model = selectModel(store.state);
              return model != null && notesSummary(readNotes(model)) != null;
            },
            builder: (context, hasNotes) => PageHeaderAction(
              icon: Badge(
                isLabelVisible: hasNotes,
                smallSize: 8,
                child: Icon(
                  hasNotes
                      ? Icons.sticky_note_2
                      : Icons.sticky_note_2_outlined,
                  semanticLabel: hasNotes ? l10n.tooltip_notes_present : null,
                ),
              ),
              label: l10n.action_notes,
              // Nothing to read without notes; they are added from the overview.
              onPressed: hasNotes
                  ? () => _openNotes(context, readNotes)
                  : null,
            ),
          ),
          const SizedBox(width: 8),
        ],
        PageHeaderAction(
          key: const Key('model_detail_copy_link'),
          icon: const Icon(Icons.link),
          label: l10n.action_copy_link,
          onPressed: () => copyPageLink(context, tab: _currentTab(context)),
        ),
        const SizedBox(width: 8),
        PageHeaderAction(
          icon: const Icon(Icons.info_outline),
          label: l10n.menu_item_info,
          onPressed: () => _openInfo(context),
        ),
        if (removeAction case final removeAction?) ...[
          const SizedBox(width: 8),
          PageHeaderAction(
            icon: const DeleteIcon(),
            label: l10n.button_delete,
            onPressed: () => _openDelete(context, removeAction),
          ),
        ],
        _SaveSlot(entry: entry, tabs: tabs),
      ],
    );
  }
}

/// The header's Save with the gap in front of it, or nothing while a tab
/// that saves on its own is selected.
class _SaveSlot extends StatelessWidget {
  const _SaveSlot({required this.entry, required this.tabs});

  final NavigationEntry entry;
  final List<DetailTab>? tabs;

  static const Widget _hidden = SizedBox.shrink();

  @override
  Widget build(BuildContext context) {
    final save = Padding(
      padding: const EdgeInsetsDirectional.only(start: 8),
      child: DetailSaveAction(entry: entry),
    );
    final tabs = this.tabs;
    if (tabs == null) return save;
    if (tabs.every((tab) => tab.autoSave)) return _hidden;
    final controller = DefaultTabController.maybeOf(context);
    if (controller == null) return save;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) =>
          tabs[controller.index].autoSave ? _hidden : save,
    );
  }
}

/// Saves the selected model of [entry]; enabled only while it has unsaved
/// edits. Replaces the floating save button the detail tabs used to carry.
///
/// It shows that it saves while the save action of [entry] runs, also when
/// the unsaved changes dialog started it.
class DetailSaveAction extends StatelessWidget {
  const DetailSaveAction({required this.entry, super.key});

  final NavigationEntry entry;

  Future<void> _save(BuildContext context) async {
    final saved = await saveUnsavedChanges(context, entry);
    if (saved && context.mounted) {
      context.showSuccessSnackBar(context.l10n.feedback_save_success);
    }
  }

  @override
  Widget build(BuildContext context) {
    final saveType = saveActionFor(entry)?.runtimeType;
    return StoreConnector<AppState, ({bool unsaved, bool saving})>(
      converter: (store) => (
        unsaved: store.state.unsavedChanges == entry,
        saving: saveType != null && store.isWaiting(saveType),
      ),
      builder: (context, vm) => PageHeaderAction(
        icon: saveIcon,
        label: context.l10n.button_save,
        primary: true,
        loading: vm.saving,
        onPressed: vm.unsaved ? () => _save(context) : null,
      ),
    );
  }
}
