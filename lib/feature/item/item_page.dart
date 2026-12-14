import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/item/item_vm_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_card_content.dart';
import 'package:stelaris/feature/model/model_create.dart';
import 'package:stelaris/feature/model/model_notes.dart';
import 'package:stelaris/feature/model/model_page.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/feature/model/model_copy.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// A widget that represents the item management page.
///
/// The [ItemPage] allows users to view, search, and manage items through a
/// [ModelPage]. It provides a dialog for creating new items and handles the
/// state management through Redux. Tapping an item navigates to its
/// dedicated detail route, since its General/Meta/Enchantments/Lore tabs
/// need more room than a dialog can comfortably offer.
class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, ItemViewModel>(
      vm: () => ItemVmFactory(),
      onInit: (store) => store.dispatchAndWait(InitListAction(itemKind)),
      builder: (context, vm) {
        return ModelPage<ItemModel>(
          entry: NavigationEntry.items,
          mapToDataModelItem: (value) => ModelCardContent(
            name: value.uiName,
            modelKey: value.key,
            projectKey: vm.projectKey,
          ),
          deleteTitle: context.l10n.dialog_item_delete_title,
          deleteWarning: context.l10n.delete_dialog_related_item,
          mapToDeleteSuccessfully: (value) =>
            context.dispatchDelete(RemoveModelAction(itemKind, value)),
          models: vm.itemModels,
          nameSelector: (model) => model.uiName,
          keySelector: (model) => model.key ?? '',
          notes: ModelNotes(
            read: (model) => model.comment,
            update: (model, notes) =>
                ModelNotesUpdateAction(itemKind, model, notes),
          ),
          copy: ModelCopy(
            title: (l10n) => l10n.dialog_item_copy,
            relations: itemCopyRelations,
            action: (source, result) =>
                CopyModelsAction(itemKind, source, result),
          ),
          projectKey: vm.projectKey,
          matchesFilter: (model, filter) => true,
          onAdd: () => openModelCreateDialog(
            context,
            NavigationEntry.items,
            vm.projectKey,
          ),
          onModelTap: (model) {
            context.dispatch(SelectModelAction(itemKind, model));
            context.goToPage(detailLocation(NavigationEntry.items.route));
          },
          onRefresh: () =>
              context.dispatchListLoad(() => RefreshListAction(itemKind)),
          loadAction: InitListAction<ItemModel>,
          onRetry: () => context.dispatch(InitListAction(itemKind)),
          hasMore: vm.hasNextPage,
          isLoadingMore: vm.isLoadingMore,
          onLoadMore: vm.hasNextPage && !vm.isLoadingMore
              ? () =>
                    context.dispatchListLoad(() => LoadMoreListAction(itemKind))
              : null,
        );
      },
    );
  }


}
