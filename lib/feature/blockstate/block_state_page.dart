import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/blockstate/block_state_vm_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/blockstate/block_state_create_dialog.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_card_content.dart';
import 'package:stelaris/feature/model/model_notes.dart';
import 'package:stelaris/feature/model/model_page.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// The namespace of every block a blockstate can be made for. The cards show
/// the block key instead of a key in the project, so they put this in front.
const String blockNamespace = 'minecraft';

/// The path of a block key, e.g. `pink_petals` for `minecraft:pink_petals`.
String blockPath(String? key) {
  final value = key ?? '';
  final colon = value.indexOf(':');
  return colon < 0 ? value : value.substring(colon + 1);
}

/// The blockstates of the project as a grid of cards. A tap opens one on its
/// detail route, as for the other models.
///
/// Every blockstate is a context of a block: its name and its block are
/// fixed once it is created, its notes are edited from the card, so what is
/// left to edit on the detail page are its rules.
class BlockStatePage extends StatelessWidget {
  const BlockStatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, BlockStateViewModel>(
      vm: () => BlockStateVmFactory(),
      onInit: (store) => store.dispatchAndWait(InitListAction(blockStateKind)),
      builder: (context, vm) {
        final l10n = context.l10n;
        return ModelPage<BlockStateModel>(
          entry: NavigationEntry.blockstates,
          mapToDataModelItem: (value) => ModelCardContent(
            name: value.uiName,
            modelKey: blockPath(value.key),
            projectKey: blockNamespace,
          ),
          deleteTitle: l10n.blockstate_delete_title,
          deleteWarning: l10n.blockstate_delete_warning,
          mapToDeleteSuccessfully: (value) =>
            context.dispatchDelete(RemoveModelAction(blockStateKind, value)),
          models: vm.models,
          nameSelector: (model) => model.uiName,
          keySelector: (model) => blockPath(model.key),
          notes: ModelNotes(
            read: (model) => model.comment,
            update: (model, notes) =>
                ModelNotesUpdateAction(blockStateKind, model, notes),
          ),
          projectKey: blockNamespace,
          matchesFilter: (_, _) => true,
          onAdd: () => openBlockStateCreateDialog(context),
          onModelTap: (model) {
            context.dispatch(SelectModelAction(blockStateKind, model));
            context.goToPage(detailLocation(NavigationEntry.blockstates.route));
          },
          onRefresh: () =>
              context.dispatchListLoad(() => RefreshListAction(blockStateKind)),
          loadAction: InitListAction<BlockStateModel>,
          onRetry: () => context.dispatch(InitListAction(blockStateKind)),
          hasMore: vm.hasNextPage,
          isLoadingMore: vm.isLoadingMore,
          onLoadMore: vm.hasNextPage && !vm.isLoadingMore
              ? () => context.dispatchListLoad(
                  () => LoadMoreListAction(blockStateKind),
                )
              : null,
        );
      },
    );
  }
}
