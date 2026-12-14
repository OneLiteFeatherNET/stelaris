import 'package:async_redux/async_redux.dart';
import 'package:flutter/foundation.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/expression_validation_state.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Asks the backend whether the selected formula [expression] parses and which
/// of the declared [variables] (their names) it reads. Typing dispatches it
/// on every change, so [Debounce] keeps only the last dispatch of a burst.
///
/// The answer is stored only while the selection still has this text and these
/// variables; an answer that arrives after either changed is dropped. A failed
/// request clears the check without a message: the editor just shows no check.
/// Nothing is asked without a selected project, as the endpoint is project
/// scoped.
class ValidateExpressionAction extends ReduxAction<AppState> with Debounce {
  ValidateExpressionAction(
    this.expression,
    this.variables, {
    this.debounceDelay = const Duration(milliseconds: 400),
  });

  final String expression;
  final List<String> variables;

  /// The pause in typing before the check is asked. Tests pass [Duration.zero]
  /// when the debounce itself is not what they check.
  final Duration debounceDelay;

  @override
  int get debounce => debounceDelay.inMilliseconds;

  /// Whether the selection still has the text and variables this asks about.
  bool get _current {
    final selected = state.selectedExpression;
    return selected != null &&
        selected.expression == expression &&
        listEquals(variableNames(selected), variables);
  }

  @override
  Future<AppState?> reduce() async {
    final projectId = state.selectedProject?.id;
    if (projectId == null || !_current) return null;
    final ExpressionValidation validation;
    try {
      validation = await ApiService().expressionApi.validate(
        projectId,
        expression,
        variables,
      );
    } catch (_) {
      if (!_current || state.expressionValidation == null) return null;
      return state.copyWith(expressionValidation: null);
    }
    if (!_current) return null;
    return state.copyWith(
      expressionValidation: ExpressionValidationState(
        expression: expression,
        variables: variables,
        validation: validation,
      ),
    );
  }
}

/// Loads the catalog of the selected project: the EvalEx functions and the
/// project's own. A catalog already loaded for the project is kept and nothing
/// is requested again. A failure is logged and leaves the catalog null, so the
/// formula editor simply offers no functions or constants, without an error.
/// Nothing is asked without a selected project, as the catalog is project
/// scoped.
class LoadExpressionCatalogAction extends ReduxAction<AppState>
    with NonReentrant {
  @override
  Future<AppState?> reduce() async {
    final projectId = state.selectedProject?.id;
    if (projectId == null) return null;
    if (state.expressionCatalog != null &&
        state.expressionCatalogProjectId == projectId) {
      return null;
    }
    return _loadCatalog(() => state, projectId);
  }
}

/// Loads the catalog of the selected project again, whatever was loaded
/// before. Dispatched when a project function is added or deleted, or saved
/// with another signature, as the project's functions in the catalog change
/// with it. The saves do not wait for it.
class ReloadExpressionCatalogAction extends ReduxAction<AppState> {
  @override
  Future<AppState?> reduce() async {
    final projectId = state.selectedProject?.id;
    if (projectId == null) return null;
    return _loadCatalog(() => state, projectId);
  }
}

/// Counts the catalog requests, so that only the answer to the latest one is
/// stored: a reload is not awaited by the save that starts it, and an earlier
/// answer arriving late must not replace a newer catalog.
int _catalogRequests = 0;

/// The state with the catalog of [projectId] fetched, or null when the
/// request failed or a later request has been started meanwhile. [current]
/// reads the state once the answer is there.
Future<AppState?> _loadCatalog(
  AppState Function() current,
  String projectId,
) async {
  final request = ++_catalogRequests;
  final catalog = await _fetchCatalog(projectId);
  if (catalog == null || request != _catalogRequests) return null;
  return current().copyWith(
    expressionCatalog: catalog,
    expressionCatalogProjectId: projectId,
  );
}

/// The catalog of [projectId], or null when the request failed.
Future<ExpressionCatalog?> _fetchCatalog(String projectId) async {
  try {
    return await ApiService().expressionApi.catalog(projectId);
  } catch (error) {
    debugPrint('Error loading the expression catalog: $error');
    return null;
  }
}
