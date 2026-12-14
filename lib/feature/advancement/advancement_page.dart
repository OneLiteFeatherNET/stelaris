import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/advancement/advancement_vm_state.dart';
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

/// A widget that represents the advancement management page.
///
/// The [AdvancementPage] allows users to view, search, and manage
/// advancements through a [ModelPage]. It provides a dialog for creating
/// new advancements and handles the state management through Redux.
/// Tapping an advancement navigates to its dedicated detail route, since an
/// advancement has more fields than would comfortably fit in a small dialog.
class AdvancementPage extends StatelessWidget {
  const AdvancementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AdvancementViewModel>(
      vm: () => AdvancementVmFactory(),
      onInit: (store) => store.dispatchAndWait(InitListAction(advancementKind)),
      builder: (context, vm) {
        return ModelPage<AdvancementModel>(
          entry: NavigationEntry.advancements,
          mapToDataModelItem: (value) => ModelCardContent(
            name: value.uiName,
            modelKey: value.key,
            projectKey: vm.projectKey,
          ),
          deleteTitle: context.l10n.dialog_advancement_delete_title,
          mapToDeleteSuccessfully: (value) =>
            context.dispatchDelete(RemoveModelAction(advancementKind, value)),
          models: vm.models,
          nameSelector: (model) => model.uiName,
          keySelector: (model) => model.key ?? '',
          notes: ModelNotes(
            read: (model) => model.comment,
            update: (model, notes) =>
                ModelNotesUpdateAction(advancementKind, model, notes),
          ),
          copy: ModelCopy(
            title: (l10n) => l10n.dialog_advancement_copy,
            action: (source, result) =>
                CopyModelsAction(advancementKind, source, result),
          ),
          projectKey: vm.projectKey,
          matchesFilter: (model, filter) => true,
          onAdd: () => openModelCreateDialog(
            context,
            NavigationEntry.advancements,
            vm.projectKey,
          ),
          onModelTap: (model) {
            context.dispatch(SelectModelAction(advancementKind, model));
            context.goToPage(detailLocation(NavigationEntry.advancements.route));
          },
          onRefresh: () => context.dispatchListLoad(
            () => RefreshListAction(advancementKind),
          ),
          loadAction: InitListAction<AdvancementModel>,
          onRetry: () => context.dispatch(InitListAction(advancementKind)),
          hasMore: vm.hasNextPage,
          isLoadingMore: vm.isLoadingMore,
          onLoadMore: vm.hasNextPage && !vm.isLoadingMore
              ? () => context.dispatchListLoad(
                  () => LoadMoreListAction(advancementKind),
                )
              : null,
        );
      },
    );
  }
}
