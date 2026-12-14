import 'package:async_redux/async_redux.dart';
import 'package:stelaris/feature/asset/picker/pick_asset_file.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/font/chars/font_char_page.dart';
import 'package:stelaris/feature/font/font_general_page.dart';
import 'package:stelaris/feature/model/model_detail_actions.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_detail_shell.dart';
import 'package:stelaris/feature/model/model_detail_tab_bar.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// The detail view reached by tapping a font card in [FontPage].
///
/// Shows the shared [ModelDetailShell] header row with its actions, with a `TabBar`/
/// `TabBarView` (General/Characters) below it as the body. Each tab renders
/// one of [FontGeneralPage]/[FontCharPage], which read the selected font
/// from Redux themselves.
class FontDetailPage extends StatelessWidget {
  const FontDetailPage({this.pickFile = pickAssetFile, super.key});

  /// Opens the file dialog for a texture upload; injectable for tests.
  final Future<PickedAssetFile?> Function() pickFile;

  /// The tabs in order. Their ids are what `?tab=` and the command palette
  /// refer to.
  static final List<DetailTab> tabs = [
    // FontFace was merged into General.
    DetailTab('general', (l10n) => l10n.tab_general, formerIds: ['fontface']),
    DetailTab(
      'characters',
      (l10n) => l10n.tab_characters,
      formerIds: ['chars'],
      autoSave: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, _FontDetailView>(
      vm: () => _FontDetailFactory(),
      onDispose: (store) =>
          store.dispatch(RemoveSelectModelAction(fontKind), notify: false),
      // Above the header, whose Save depends on the selected tab.
      builder: (context, vm) => DefaultTabController(
        // Keyed by the requested tab: a new ?tab= on the same route has to
        // start a new controller, or the old tab would stay selected.
        key: ValueKey(requestedTab(context)),
        initialIndex: initialTabIndex(context, tabs),
        length: tabs.length,
        child: ModelDetailShell(
          entry: NavigationEntry.font,
          title: vm.title,
          actions: [
            ModelDetailActions<FontModel>(
              entry: NavigationEntry.font,
              selectModel: (state) => state.selectedFont,
              nameSelector: (model) => model.uiName,
              keySelector: (model) => model.key ?? '',
              deleteTitle: context.l10n.dialog_font_delete_title,
              deleteWarning: context.l10n.delete_dialog_related_font,
              removeAction: (model) => RemoveModelAction(fontKind, model),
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
              Expanded(
                child: TabBarView(
                  children: [
                    FontGeneralPage(pickFile: pickFile),
                    const FontCharPage(),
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

class _FontDetailView extends Vm {
  _FontDetailView({required this.title}) : super(equals: [title]);

  final String? title;
}

class _FontDetailFactory extends VmFactory<AppState, FontDetailPage, _FontDetailView> {
  @override
  _FontDetailView fromStore() => _FontDetailView(title: state.selectedFont?.uiName);
}
