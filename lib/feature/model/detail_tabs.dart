import 'package:async_redux/async_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// The query parameter a detail route reads its starting tab from, e.g.
/// `/items/<id>?tab=lore`.
const String detailTabParameter = 'tab';

/// The route parameter a detail route names its model by, as in
/// `/projects/<projectId>/items/<id>`.
const String modelIdParameter = 'modelId';

/// One tab of a detail page.
///
/// The [id] is what `?tab=` links and the command palette refer to, so it
/// stays stable; the visible [label] comes from the localizations and can
/// change freely.
class DetailTab {
  const DetailTab(
    this.id,
    this.label, {
    this.formerIds = const [],
    this.autoSave = false,
  });

  /// Lowercase, stable name of the tab, e.g. `lore`.
  final String id;

  /// The tab's visible name.
  final String Function(AppLocalizations l10n) label;

  /// Ids this tab was known by before, still accepted in `?tab=` so older
  /// links keep working (e.g. `meta` after it was merged into `general`).
  final List<String> formerIds;

  /// Whether the tab saves each change right away, e.g. a list with its own
  /// endpoints. The header shows no Save on such a tab, there is nothing to
  /// save there.
  final bool autoSave;

  /// Whether [requested] names this tab, by its id or a former one.
  bool matches(String requested) {
    final String name = requested.toLowerCase();
    return name == id || formerIds.contains(name);
  }
}

/// The tab a detail page should start on: the one named by the route's
/// [detailTabParameter] (see [DetailTab.matches]), or the first when the
/// parameter is missing or names no tab.
int initialTabIndex(BuildContext context, List<DetailTab> tabs) {
  final String? requested = requestedTab(context);
  if (requested == null) {
    return 0;
  }
  final int index = tabs.indexWhere((tab) => tab.matches(requested));
  return index < 0 ? 0 : index;
}

/// The raw [detailTabParameter] of the current route, if any.
String? requestedTab(BuildContext context) {
  return GoRouterState.of(context).uri.queryParameters[detailTabParameter];
}

/// Where the detail page of the model with [id] under [listRoute] lives,
/// optionally opened on [tab]. Without an [id] there is no model to name, and
/// [listRoute] itself is returned.
String detailLocation(String listRoute, String? id, [DetailTab? tab]) {
  if (id == null || id.isEmpty) {
    return listRoute;
  }
  final String path = '$listRoute/${Uri.encodeComponent(id)}';
  if (tab == null) {
    return path;
  }
  return Uri(
    path: path,
    queryParameters: {detailTabParameter: tab.id},
  ).toString();
}

/// Whether [location], a page path without its project, is a detail page
/// below [listRoute], whichever model it shows.
bool isDetailLocation(String listRoute, String location) {
  final String path = location.split('?').first;
  if (!path.startsWith('$listRoute/')) {
    return false;
  }
  final String rest = path.substring(listRoute.length + 1);
  return rest.isNotEmpty && !rest.contains('/');
}

/// Opening a model's detail page from wherever it is listed.
extension OpenModelDetail on BuildContext {
  /// Selects [model] and goes to its detail page, on [tab] when given.
  /// Selecting first lets the page show at once instead of loading the
  /// model its location names.
  void openModelDetail<T extends ProjectContent<T>>(
    ModelKind<T> kind,
    T model, {
    DetailTab? tab,
  }) {
    dispatch(SelectModelAction(kind, model));
    goToPage(detailLocation(kind.entry.route, model.id, tab));
  }
}
