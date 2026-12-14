import 'package:async_redux/async_redux.dart';
import 'package:dio/dio.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/api/state/actions/expression/expression_actions.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/actions/unsaved_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';

final _functions = ModelKind<ExpressionFunctionModel>(
  of: (state) => state.expressionFunctions,
  withList: (state, list) => state.copyWith(expressionFunctions: list),
  api: () => ApiService().expressionFunctionApi,
  selectedOf: (state) => state.selectedExpressionFunction,
  withSelected: (state, model) =>
      state.copyWith(selectedExpressionFunction: model),
  entry: NavigationEntry.function,
  // The rejection of an earlier save belongs to the selection it was for.
  resetSelectionState: (state) =>
      state.copyWith(expressionFunctionProblem: null),
);

/// Selects [model] for its detail page. Its unsaved flag and the rejection of
/// an earlier save go with the previous selection.
class SelectExpressionFunctionAction
    extends SelectModelAction<ExpressionFunctionModel> {
  SelectExpressionFunctionAction(ExpressionFunctionModel model)
    : super(_functions, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectedExpressionFunction
    extends RemoveSelectModelAction<ExpressionFunctionModel> {
  RemoveSelectedExpressionFunction() : super(_functions);
}

/// Refetches the first page of the functions and replaces what was loaded.
class RefreshExpressionFunctionAction
    extends RefreshListAction<ExpressionFunctionModel> {
  RefreshExpressionFunctionAction() : super(_functions);
}

/// Loads the first page of the functions when none is loaded.
class InitExpressionFunctionAction
    extends InitListAction<ExpressionFunctionModel> {
  InitExpressionFunctionAction() : super(_functions);
}

/// Appends the next page of the functions. While it loads,
/// `isWaiting(LoadMoreExpressionFunctionsAction)` is true.
class LoadMoreExpressionFunctionsAction
    extends LoadMoreListAction<ExpressionFunctionModel> {
  LoadMoreExpressionFunctionsAction() : super(_functions);
}

/// Deletes [model] in the backend and drops it from the list. The catalog
/// loses the function, so it is loaded again.
class ExpressionFunctionRemoveAction
    extends RemoveModelAction<ExpressionFunctionModel> {
  ExpressionFunctionRemoveAction(ExpressionFunctionModel model)
    : super(_functions, model);

  @override
  Future<AppState?> reduce() async {
    final AppState? removed = await super.reduce();
    dispatch(ReloadExpressionCatalogAction());
    return removed;
  }
}

/// Creates [model] in the backend and selects it. The catalog gains the
/// function, so it is loaded again.
class ExpressionFunctionAddAction
    extends AddModelAction<ExpressionFunctionModel> {
  ExpressionFunctionAddAction(ExpressionFunctionModel model)
    : super(_functions, model);

  @override
  Future<AppState?> reduce() async {
    final AppState? added = await super.reduce();
    dispatch(ReloadExpressionCatalogAction());
    return added;
  }
}

/// Stages [newEntry] as the selection. The rejection of the last save no
/// longer describes it.
class UpdateExpressionFunctionAction
    extends UpdateModelAction<ExpressionFunctionModel> {
  UpdateExpressionFunctionAction(ExpressionFunctionModel newEntry)
    : super(_functions, newEntry);

  @override
  AppState reduce() => super.reduce().copyWith(expressionFunctionProblem: null);
}

/// Saves new [notes] for [model] straight from the overview.
class ExpressionFunctionNotesUpdateAction
    extends ModelNotesUpdateAction<ExpressionFunctionModel> {
  ExpressionFunctionNotesUpdateAction(
    ExpressionFunctionModel model,
    String? notes,
  ) : super(_functions, model, notes);
}

/// Saves the selected function. A rejection (HTTP 400) is kept in the state,
/// so the fields it names can show it, and is thrown on as a [ProblemDetail]
/// for the save's own message.
///
/// The catalog is loaded again only when the save changed the function's
/// signature, or when no stored copy of it is loaded to compare with.
class ExpressionFunctionDatabaseUpdate extends ReduxAction<AppState>
    with Throttle {
  ExpressionFunctionDatabaseUpdate();

  @override
  Future<AppState?> reduce() async {
    if (state.selectedExpressionFunction == null) return null;
    final ExpressionFunctionModel selected = state.selectedExpressionFunction!;
    final ExpressionFunctionModel response;
    try {
      response = await ApiService().expressionFunctionApi.update(selected);
    } on DioException catch (error) {
      if (error.response?.statusCode != 400) rethrow;
      final problem = ProblemDetail.fromDioException(error);
      dispatchSync(_SetExpressionFunctionProblem(problem));
      throw problem;
    }
    final stored = state.expressionFunctions.items
        .where((element) => element.id == selected.id)
        .firstOrNull;
    if (stored == null || _changesCatalog(stored, response)) {
      dispatch(ReloadExpressionCatalogAction());
    }
    return state
        .copyWith(
          expressionFunctions: state.expressionFunctions.replacingWhere(
            (element) => element.id == selected.id,
            response,
          ),
          selectedExpressionFunction: response,
          expressionFunctionProblem: null,
        )
        .clearUnsavedChanges(NavigationEntry.function);
  }
}

/// Whether [saved] shows another entry in the catalog than [before]: the
/// catalog lists a function by its name, kind, return type and parameters, so
/// a changed body or comment leaves it as it is. A parameter's test value is
/// not part of its signature.
bool _changesCatalog(
  ExpressionFunctionModel before,
  ExpressionFunctionModel saved,
) {
  if (before.name != saved.name ||
      before.kind != saved.kind ||
      before.returnType != saved.returnType ||
      before.parameters.length != saved.parameters.length) {
    return true;
  }
  for (var i = 0; i < saved.parameters.length; i++) {
    final a = before.parameters[i];
    final b = saved.parameters[i];
    if (a.name != b.name || a.type != b.type) return true;
  }
  return false;
}

class _SetExpressionFunctionProblem extends ReduxAction<AppState> {
  final ProblemDetail problem;

  _SetExpressionFunctionProblem(this.problem);

  @override
  AppState reduce() => state.copyWith(expressionFunctionProblem: problem);
}
