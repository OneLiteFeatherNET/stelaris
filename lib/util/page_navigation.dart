import 'package:async_redux/async_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';

/// The project list, and the route every project's pages live below, at
/// `/projects/<projectId>`.
const String projectSelectionRoute = '/projects';

/// The route parameter a location names its project by.
const String projectIdParameter = 'projectId';

/// The route pattern a project's pages live below.
const String projectRoutePattern =
    '$projectSelectionRoute/:$projectIdParameter';

/// `/projects/<projectId>`, then what follows it, if anything.
final RegExp _belowProject = RegExp(
  '^${RegExp.escape(projectSelectionRoute)}/([^/?]+)(/[^?]*)?',
);

/// The project [location] lies below, or null outside the projects.
String? projectIdOf(String location) =>
    _belowProject.firstMatch(location)?.group(1);

/// [location] the way the pages tell each other apart: by their own route,
/// such as `/items/detail`, whatever project they belong to.
///
/// Every page reads its location through here and [PageNavigation], so they
/// need not know that their URL starts with the project.
String pagePath(String location) {
  final Match? match = _belowProject.firstMatch(location);
  if (match == null) {
    return location;
  }
  return match.group(2) ?? '/';
}

/// Where the page at [path] - a route such as `/items/detail`, with its query
/// if it has one - lives for the project with [projectId]: below that
/// project, or the project list when there is none to go to.
String projectLocation(String path, String? projectId) {
  if (projectId == null || projectId.isEmpty) {
    return projectSelectionRoute;
  }
  return '$projectSelectionRoute/$projectId$path';
}

/// Reads and changes which page is shown, by the pages' own routes (see
/// [pagePath]).
extension PageNavigation on BuildContext {
  /// The page of the route this context is built in.
  String get pageLocation => pagePath(GoRouterState.of(this).matchedLocation);

  /// The page the router shows right now, also from outside its routes, e.g.
  /// from a dialog or the palette.
  String get shownPageLocation =>
      pagePath(GoRouter.of(this).state.matchedLocation);

  /// Goes to the page at [path] of the project shown now: the one the
  /// location names, which may still be loading, or else the selected one.
  /// Without either it goes to [path] as it is, which the router's guard
  /// sends on to the project list.
  void goToPage(String path) {
    final String? projectId =
        projectIdOf(GoRouter.of(this).state.matchedLocation) ??
        StoreProvider.state<AppState>(this, notify: false).selectedProject?.id;
    go(projectId == null ? path : projectLocation(path, projectId));
  }
}
