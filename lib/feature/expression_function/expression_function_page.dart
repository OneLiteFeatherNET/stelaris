import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/expression/expression_function_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/expression_function/expression_function_vm_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_create.dart';
import 'package:stelaris/feature/model/model_notes.dart';
import 'package:stelaris/feature/model/model_page.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// The project's functions: lists them through a [ModelPage], creates and
/// deletes them. Tapping one opens its detail route.
class ExpressionFunctionPage extends StatelessWidget {
  const ExpressionFunctionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, ExpressionFunctionViewModel>(
      vm: () => ExpressionFunctionVmFactory(),
      onInit: (store) =>
          store.dispatchAndWait(InitListAction(expressionFunctionKind)),
      builder: (context, vm) {
        return ModelPage<ExpressionFunctionModel>(
          entry: NavigationEntry.function,
          mapToDataModelItem: (value) => _FunctionCardContent(function: value),
          deleteTitle: context.l10n.dialog_expression_function_delete_title,
          mapToDeleteSuccessfully: (value) =>
            context.dispatchDelete(ExpressionFunctionRemoveAction(value)),
          models: vm.models,
          nameSelector: (model) => model.uiName,
          keySelector: (model) => model.name,
          notes: ModelNotes(
            read: (model) => model.comment,
            update: (model, notes) =>
                ModelNotesUpdateAction(expressionFunctionKind, model, notes),
          ),
          projectKey: vm.projectKey,
          matchesFilter: (model, filter) => true,
          onAdd: () => openModelCreateDialog(
            context,
            NavigationEntry.function,
            vm.projectKey,
          ),
          onModelTap: (model) {
            context.dispatch(SelectModelAction(expressionFunctionKind, model));
            context.goToPage(detailLocation(NavigationEntry.function.route));
          },
          onRefresh: () => context.dispatchListLoad(
            () => RefreshListAction(expressionFunctionKind),
          ),
          loadAction: InitListAction<ExpressionFunctionModel>,
          onRetry: () =>
              context.dispatch(InitListAction(expressionFunctionKind)),
          hasMore: vm.hasNextPage,
          isLoadingMore: vm.isLoadingMore,
          onLoadMore: vm.hasNextPage && !vm.isLoadingMore
              ? () => context.dispatchListLoad(
                  () => LoadMoreListAction(expressionFunctionKind),
                )
              : null,
        );
      },
    );
  }
}

/// A function's card: its name, and its identifier with the parameters it
/// takes, as a formula calls it.
class _FunctionCardContent extends StatelessWidget {
  const _FunctionCardContent({required this.function});

  final ExpressionFunctionModel function;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final parameters = function.parameters.map((p) => p.name).join(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          function.uiName,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          '${function.name}($parameters)',
          style: theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
