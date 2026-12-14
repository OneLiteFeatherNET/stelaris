import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/model/model_detail_actions.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_detail_shell.dart';
import 'package:stelaris/feature/model/model_detail_tab_bar.dart';
import 'package:stelaris/feature/sound/sound_file_entries.dart';
import 'package:stelaris/feature/sound/sound_general_page.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// The detail view reached by tapping a sound event card in [SoundPage].
///
/// Shows the shared [ModelDetailShell] header row with its actions, with a `TabBar`/
/// `TabBarView` (General/Entries) below it as the body. Each tab renders
/// one of the existing, unchanged [SoundGeneralPage]/[SoundFileEntryPage]
/// widgets, which already read the selected sound event from Redux
/// themselves.
class SoundDetailPage extends StatelessWidget {
  const SoundDetailPage({super.key});

  /// The tabs in order. Their ids are what `?tab=` and the command palette
  /// refer to.
  static final List<DetailTab> tabs = [
    DetailTab('general', (l10n) => l10n.tab_general),
    DetailTab('entries', (l10n) => l10n.tab_entries, autoSave: true),
  ];

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, _SoundDetailView>(
      vm: () => _SoundDetailFactory(),
      onDispose: (store) =>
          store.dispatch(RemoveSelectModelAction(soundKind), notify: false),
      // Above the header, whose Save depends on the selected tab.
      builder: (context, vm) => DefaultTabController(
        // Keyed by the requested tab: a new ?tab= on the same route has to
        // start a new controller, or the old tab would stay selected.
        key: ValueKey(requestedTab(context)),
        initialIndex: initialTabIndex(context, tabs),
        length: tabs.length,
        child: ModelDetailShell(
          entry: NavigationEntry.sound,
          title: vm.title,
          actions: [
            ModelDetailActions<SoundEventModel>(
              entry: NavigationEntry.sound,
              selectModel: (state) => state.selectedSoundEvent,
              nameSelector: (model) => model.uiName,
              keySelector: (model) => model.key ?? '',
              deleteTitle: context.l10n.dialog_sound_delete_title,
              deleteWarning: context.l10n.delete_dialog_related_sound,
              removeAction: (model) => RemoveModelAction(soundKind, model),
              readNotes: (model) => model.comment,
              tabs: tabs,
            ),
          ],
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ModelDetailTabBar(
                tabs: [for (final tab in tabs) Tab(text: tab.label(context.l10n))],
              ),
              const Expanded(
                child: TabBarView(
                  children: [
                    SoundGeneralPage(),
                    _EntriesTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SoundDetailView extends Vm {
  _SoundDetailView({required this.title}) : super(equals: [title]);

  final String? title;
}

class _SoundDetailFactory
    extends VmFactory<AppState, SoundDetailPage, _SoundDetailView> {
  @override
  _SoundDetailView fromStore() =>
      _SoundDetailView(title: state.selectedSoundEvent?.uiName);
}

/// The files tab, whose keys play only while it is the selected tab: it
/// stays alive behind the other one.
class _EntriesTab extends StatelessWidget {
  const _EntriesTab();

  static final int _index = SoundDetailPage.tabs.indexWhere(
    (tab) => tab.id == 'entries',
  );

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context);
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) =>
          SoundFileEntryPage(shortcutsEnabled: controller.index == _index),
    );
  }
}
