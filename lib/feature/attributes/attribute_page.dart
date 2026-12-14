import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/api/state/factory/attribute/attribute_vm_state.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/filter_option.dart';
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

/// A widget that represents the attribute management page.
///
/// The [AttributePage] allows users to view, search, filter, and manage
/// attributes through a [ModelPage]. It provides a dialog for creating new
/// attributes and handles the state management through Redux. Tapping an
/// attribute navigates to its dedicated detail route, as for the other
/// models.
class AttributePage extends StatelessWidget {
  /// Creates an instance of [AttributePage].
  const AttributePage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AttributeViewModel>(
      vm: () => AttributeVmFactory(),
      onInit: (store) => store.dispatchAndWait(InitListAction(attributeKind)),
      builder: (context, vm) {
        final hasDefaultValueFilter = FilterOption(
          'has_default_value',
          context.l10n.filter_attribute_has_default_value,
        );
        final hasMaximumValueFilter = FilterOption(
          'has_maximum_value',
          context.l10n.filter_attribute_has_maximum_value,
        );
        final syncedFilter = FilterOption(
          'synced',
          context.l10n.filter_attribute_synced,
        );

        return ModelPage<AttributeModel>(
          entry: NavigationEntry.attributes,
          mapToDataModelItem: (value) => ModelCardContent(
            name: value.uiName,
            modelKey: value.key,
            projectKey: vm.projectKey,
          ),
          deleteTitle: context.l10n.dialog_attribute_delete_title,
          mapToDeleteSuccessfully: (value) =>
            context.dispatchDelete(RemoveModelAction(attributeKind, value)),
          models: vm.models,
          nameSelector: (model) => model.uiName,
          keySelector: (model) => model.key ?? '',
          notes: ModelNotes(
            read: (model) => model.comment,
            update: (model, notes) =>
                ModelNotesUpdateAction(attributeKind, model, notes),
          ),
          copy: ModelCopy(
            title: (l10n) => l10n.dialog_attribute_copy,
            action: (source, result) =>
                CopyModelsAction(attributeKind, source, result),
          ),
          projectKey: vm.projectKey,
          filterOptions: [
            hasDefaultValueFilter,
            hasMaximumValueFilter,
            syncedFilter,
          ],
          matchesFilter: (model, filter) => switch (filter.id) {
            'has_default_value' => model.defaultValue != 0,
            'has_maximum_value' => model.maximumValue != 0,
            'synced' => model.synced,
            _ => true,
          },
          onAdd: () => openModelCreateDialog(
            context,
            NavigationEntry.attributes,
            vm.projectKey,
          ),
          onModelTap: (model) {
            context.dispatch(SelectModelAction(attributeKind, model));
            context.goToPage(detailLocation(NavigationEntry.attributes.route));
          },
          onRefresh: () =>
              context.dispatchListLoad(() => RefreshListAction(attributeKind)),
          loadAction: InitListAction<AttributeModel>,
          onRetry: () => context.dispatch(InitListAction(attributeKind)),
          hasMore: vm.hasNextPage,
          isLoadingMore: vm.isLoadingMore,
          onLoadMore: vm.hasNextPage && !vm.isLoadingMore
              ? () => context.dispatchListLoad(
                  () => LoadMoreListAction(attributeKind),
                )
              : null,
        );
      },
    );
  }
}
