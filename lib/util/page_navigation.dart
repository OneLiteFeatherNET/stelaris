import 'package:async_redux/async_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';

/// [location] the way the pages tell each other apart: by their own route,
/// such as `/items/detail`, whatever project they belong to.
///
/// Every page reads its location through here and [PageNavigation], so the
/// project a page belongs to can become part of its URL in one place.
String pagePath(String location) => location;

/// Where the page at [path] - a route such as `/items/detail`, with its query
/// if it has one - lives for the project with [projectId].
String projectLocation(String path, String? projectId) => path;

/// Reads and changes which page is shown, by the pages' own routes (see
/// [pagePath]).
extension PageNavigation on BuildContext {
  /// The page of the route this context is built in.
  String get pageLocation => pagePath(GoRouterState.of(this).matchedLocation);

  /// The page the router shows right now, also from outside its routes, e.g.
  /// from a dialog or the palette.
  String get shownPageLocation =>
      pagePath(GoRouter.of(this).state.matchedLocation);

  /// Goes to the page at [path] of the selected project.
  void goToPage(String path) {
    final String? projectId = StoreProvider.state<AppState>(
      this,
      notify: false,
    ).selectedProject?.id;
    go(projectLocation(path, projectId));
  }
}
