import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/auth/auth_sessions.dart';
import 'package:stelaris/auth/auth_state.dart';
import 'package:stelaris/feature/auth/sign_in_page.dart';
import 'package:stelaris/feature/build/generator_page.dart'
    deferred as generator_page;
import 'package:stelaris/feature/base/base_page.dart';
import 'package:stelaris/feature/base/unsaved/unsaved_changes_guard.dart';
import 'package:stelaris/feature/project/project_gate.dart';
import 'package:stelaris/feature/project/project_selection_page.dart';
import 'package:stelaris/util/deferred_widget.dart';
import 'package:stelaris/util/page_navigation.dart';

export 'package:stelaris/util/page_navigation.dart'
    show projectSelectionRoute;

import 'package:stelaris/feature/attributes/attribute_page.dart'
    deferred as attribute_page;
import 'package:stelaris/feature/font/font_page.dart' deferred as font_page;
import 'package:stelaris/feature/item/item_page.dart' deferred as item_page;
import 'package:stelaris/feature/advancement/advancement_page.dart'
    deferred as advancement_page;
import 'package:stelaris/feature/sound/sound_page.dart' deferred as sound_page;
import 'package:stelaris/feature/asset/models/models_page.dart'
    deferred as models_page;
import 'package:stelaris/feature/asset/textures/textures_page.dart'
    deferred as textures_page;
import 'package:stelaris/feature/blockstate/block_state_page.dart'
    deferred as block_state_page;
import 'package:stelaris/feature/attributes/attribute_detail_page.dart'
    deferred as attribute_detail_page;
import 'package:stelaris/feature/font/font_detail_page.dart'
    deferred as font_detail_page;
import 'package:stelaris/feature/item/item_detail_page.dart'
    deferred as item_detail_page;
import 'package:stelaris/feature/advancement/advancement_detail_page.dart'
    deferred as advancement_detail_page;
import 'package:stelaris/feature/sound/sound_detail_page.dart'
    deferred as sound_detail_page;
import 'package:stelaris/feature/blockstate/block_state_detail_page.dart'
    deferred as block_state_detail_page;
import 'package:stelaris/feature/expression/expression_page.dart'
    deferred as expression_page;
import 'package:stelaris/feature/expression/expression_detail_page.dart'
    deferred as expression_detail_page;
import 'package:stelaris/feature/expression_function/expression_function_page.dart'
    deferred as expression_function_page;
import 'package:stelaris/feature/expression_function/expression_function_detail_page.dart'
    deferred as expression_function_detail_page;

/// Where an unauthenticated visitor is sent, and the one route the guard below
/// lets through - otherwise signing in would redirect to itself.
const String signInRoute = '/sign-in';

/// Carries the route somebody asked for, so signing in can put them back there
/// instead of on a default page.
const String signInFromParameter = 'from';

/// Sends anyone without a session to [signInRoute], remembering where they were
/// headed.
///
/// Returns null - meaning "no opinion" - in exactly two cases: a deployment
/// that configured no identity provider, where the feature is switched off
/// entirely, and somebody who is already signed in.
///
/// Everything else is sent to [signInRoute], a provider that could not be
/// reached included. That page explains an unreachable provider and offers to
/// retry; letting people through instead would turn a broken provider into a
/// deployment with no authentication at all, which is the one outcome this
/// must never produce.
///
/// This runs ahead of [projectSelectionRedirect]. Order matters: bouncing an
/// unauthenticated visitor to the project list first would throw away the route
/// they actually asked for, which is the one thing they should get back after
/// signing in.
String? authRedirect(BuildContext context, GoRouterState state) {
  final AuthState? auth = AuthSessions.current?.state;
  if (auth == null || !auth.isEnabled || auth.isSignedIn) {
    return null;
  }
  if (state.matchedLocation == signInRoute) {
    return null;
  }
  return Uri(
    path: signInRoute,
    queryParameters: <String, String>{
      signInFromParameter: state.matchedLocation,
    },
  ).toString();
}

/// The two guards, in the order they have to run.
///
/// go_router takes one top-level redirect, so they are composed rather than
/// listed. Authentication first: see [authRedirect].
///
/// [signInRoute] then leaves before the project guard sees it. It has to:
/// signing in happens before a project is chosen, so the project guard would
/// send the visitor to the project list, which the auth guard would send back
/// to sign-in, and go_router would give up on the loop with a blank page.
String? appRedirect(BuildContext context, GoRouterState state) {
  final String? toSignIn = authRedirect(context, state);
  if (toSignIn != null) {
    return toSignIn;
  }
  if (state.matchedLocation == signInRoute) {
    return null;
  }
  return projectSelectionRedirect(context, state);
}

/// Sends a location that names no project to one that does.
///
/// A location below a project passes: its [ProjectGate] selects that project.
/// A page's own route without one - a bookmark from before the pages lived
/// below their project - goes to that page of the selected project, and
/// anything else to [projectSelectionRoute] while no project is selected.
///
/// Extracted as a standalone function so it can be exercised against an
/// isolated [GoRouter] in tests instead of the app's singleton [router].
String? projectSelectionRedirect(BuildContext context, GoRouterState state) {
  final String location = state.matchedLocation;
  if (location == projectSelectionRoute || projectIdOf(location) != null) {
    return null;
  }
  try {
    final String? projectId = StoreProvider.state<AppState>(
      context,
    ).selectedProject?.id;
    if (projectId == null) {
      return projectSelectionRoute;
    }
    if (destinationForLocation(sidebarPages, location) != null) {
      return projectLocation(state.uri.toString(), projectId);
    }
  } on StoreException catch (_) {}
  return null;
}

/// The redirect of [entry]'s detail route: back to [entry]'s overview of the
/// same project when [isSelected] finds nothing selected. That is reachable by a direct URL
/// visit or a page reload, since a detail route relies entirely on the
/// already-dispatched Redux selection rather than a route parameter.
String? Function(BuildContext, GoRouterState) detailRedirect(
  NavigationEntry entry,
  bool Function(AppState state) isSelected,
) => (context, state) {
  try {
    final appState = StoreProvider.state<AppState>(context);
    final isAtDetail =
        pagePath(state.matchedLocation) == '${entry.route}/detail';

    if (isAtDetail && !isSelected(appState)) {
      return projectLocation(
        entry.route,
        state.pathParameters[projectIdParameter],
      );
    }
  } on StoreException catch (_) {}
  return null;
};

final advancementDetailRedirect = detailRedirect(
  NavigationEntry.advancements,
  (state) => state.selectedAdvancement != null,
);

final attributeDetailRedirect = detailRedirect(
  NavigationEntry.attributes,
  (state) => state.selectedAttribute != null,
);

final blockStateDetailRedirect = detailRedirect(
  NavigationEntry.blockstates,
  (state) => state.selectedBlockState != null,
);

final fontDetailRedirect = detailRedirect(
  NavigationEntry.font,
  (state) => state.selectedFont != null,
);

final soundDetailRedirect = detailRedirect(
  NavigationEntry.sound,
  (state) => state.selectedSoundEvent != null,
);

final expressionDetailRedirect = detailRedirect(
  NavigationEntry.expression,
  (state) => state.selectedExpression != null,
);

final expressionFunctionDetailRedirect = detailRedirect(
  NavigationEntry.function,
  (state) => state.selectedExpressionFunction != null,
);

final itemDetailRedirect = detailRedirect(
  NavigationEntry.items,
  (state) => state.selectedItem != null,
);

/// The transition used when navigating from a model grid page to its
/// detail route and back: the detail page slides in from the right (and
/// back out on pop) with a matching fade, while the grid underneath stays
/// put — a drill-down feel distinct from the plain cross-fade used between
/// top-level nav tabs.
Widget buildDetailSlideTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  final slideCurve = CurvedAnimation(
    parent: animation,
    curve: Curves.easeInOutCubic,
  );
  // Delayed relative to the slide: full opacity is reached only at the very
  // end, in sync with the slide settling, instead of the content looking
  // fully "arrived" while it's still visibly moving.
  final fadeCurve = CurvedAnimation(
    parent: animation,
    curve: const Interval(0.3, 1, curve: Curves.easeOut),
  );
  return SlideTransition(
    position: Tween<Offset>(
      begin: const Offset(1, 0),
      end: Offset.zero,
    ).animate(slideCurve),
    child: FadeTransition(opacity: fadeCurve, child: child),
  );
}

/// A page that fades in, as the project list and the pages of the sidebar
/// do; only a detail page slides in, see [buildDetailSlideTransition].
CustomTransitionPage<void> _fadePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    key: state.pageKey,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

/// The detail page below a list: shown only while [redirect] finds its model
/// selected, it asks before unsaved edits are left behind and slides in over
/// the list.
typedef DetailPage = ({
  GoRouterRedirect redirect,
  LibraryLoader loader,
  DeferredWidgetBuilder builder,
});

/// The route of [destination]'s page below its project, whose library [loader] loads on the
/// first visit before [builder] builds it from the route's state, with its
/// [detail] page below it when it has one.
GoRoute _pageRoute(
  SidebarDestination destination, {
  required LibraryLoader loader,
  required Widget Function(BuildContext context, GoRouterState state) builder,
  DetailPage? detail,
}) {
  return GoRoute(
    path: '$projectRoutePattern${destination.route}',
    pageBuilder: (context, state) => _fadePage(
      state,
      DeferredWidget(loader: loader, builder: () => builder(context, state)),
    ),
    routes: [
      if (detail != null)
        GoRoute(
          path: 'detail',
          redirect: detail.redirect,
          onExit: detailExitGuard,
          pageBuilder: (context, state) => CustomTransitionPage<void>(
            child: DeferredWidget(
              loader: detail.loader,
              builder: detail.builder,
            ),
            key: state.pageKey,
            transitionsBuilder: buildDetailSlideTransition,
          ),
        ),
    ],
  );
}

/// The frame around a project's pages: the sidebar and the AppBar, with the
/// page itself shown only once the project its location names is selected.
Widget projectPageShell(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return BasePage(
    child: ProjectGate(
      projectId: state.pathParameters[projectIdParameter]!,
      child: child,
    ),
  );
}

/// Re-runs the guards whenever the session changes.
///
/// Without this a session that expires while the app is open would leave the
/// person on a page they can no longer use: go_router only consults its
/// redirect on a navigation, and nothing navigates when a token quietly runs
/// out.
class AuthRouterRefresh extends ChangeNotifier {
  AuthRouterRefresh() {
    _changes = AuthSessions.current?.states.listen((_) => notifyListeners());
  }

  StreamSubscription<AuthState>? _changes;

  @override
  void dispose() {
    _changes?.cancel();
    super.dispose();
  }
}

final GoRouter router = GoRouter(
  initialLocation: projectSelectionRoute,
  redirect: appRedirect,
  refreshListenable: AuthRouterRefresh(),
  routes: [
    GoRoute(
      path: signInRoute,
      builder: (context, state) =>
          SignInPage(returnTo: state.uri.queryParameters[signInFromParameter]),
    ),
    GoRoute(
      path: projectSelectionRoute,
      pageBuilder: (context, state) =>
          _fadePage(state, const ProjectSelectionPage()),
    ),
    ShellRoute(
      builder: projectPageShell,
      routes: [
        _pageRoute(
          NavigationEntry.attributes,
          loader: attribute_page.loadLibrary,
          builder: (_, _) => attribute_page.AttributePage(),
          detail: (
            redirect: attributeDetailRedirect,
            loader: attribute_detail_page.loadLibrary,
            builder: () => attribute_detail_page.AttributeDetailPage(),
          ),
        ),
        _pageRoute(
          NavigationEntry.items,
          loader: item_page.loadLibrary,
          builder: (_, _) => item_page.ItemPage(),
          detail: (
            redirect: itemDetailRedirect,
            loader: item_detail_page.loadLibrary,
            builder: () => item_detail_page.ItemDetailPage(),
          ),
        ),
        _pageRoute(
          NavigationEntry.advancements,
          loader: advancement_page.loadLibrary,
          builder: (_, _) => advancement_page.AdvancementPage(),
          detail: (
            redirect: advancementDetailRedirect,
            loader: advancement_detail_page.loadLibrary,
            builder: () => advancement_detail_page.AdvancementDetailPage(),
          ),
        ),
        _pageRoute(
          NavigationEntry.font,
          loader: font_page.loadLibrary,
          builder: (_, _) => font_page.FontPage(),
          detail: (
            redirect: fontDetailRedirect,
            loader: font_detail_page.loadLibrary,
            builder: () => font_detail_page.FontDetailPage(),
          ),
        ),
        _pageRoute(
          NavigationEntry.sound,
          loader: sound_page.loadLibrary,
          builder: (_, _) => sound_page.SoundPage(),
          detail: (
            redirect: soundDetailRedirect,
            loader: sound_detail_page.loadLibrary,
            builder: () => sound_detail_page.SoundDetailPage(),
          ),
        ),
        _pageRoute(
          NavigationEntry.blockstates,
          loader: block_state_page.loadLibrary,
          builder: (_, _) => block_state_page.BlockStatePage(),
          detail: (
            redirect: blockStateDetailRedirect,
            loader: block_state_detail_page.loadLibrary,
            builder: () => block_state_detail_page.BlockStateDetailPage(),
          ),
        ),
        _pageRoute(
          AssetNavigationEntry.models,
          loader: models_page.loadLibrary,
          builder: (context, state) => models_page.ModelsPage(
            // The selection is in the URL, so a reload keeps it.
            selectedId: state.uri.queryParameters['id'],
            onSelected: (id) => context.goToPage(
              Uri(
                path: AssetNavigationEntry.models.route,
                queryParameters: id == null ? null : {'id': id},
              ).toString(),
            ),
          ),
        ),
        _pageRoute(
          AssetNavigationEntry.textures,
          loader: textures_page.loadLibrary,
          builder: (_, _) => textures_page.TexturesPage(),
        ),
        _pageRoute(
          NavigationEntry.expression,
          loader: expression_page.loadLibrary,
          builder: (_, _) => expression_page.ExpressionPage(),
          detail: (
            redirect: expressionDetailRedirect,
            loader: expression_detail_page.loadLibrary,
            builder: () => expression_detail_page.ExpressionDetailPage(),
          ),
        ),
        _pageRoute(
          BuildNavigationEntry.generator,
          loader: generator_page.loadLibrary,
          builder: (_, _) => generator_page.GeneratorPage(),
        ),
        _pageRoute(
          NavigationEntry.function,
          loader: expression_function_page.loadLibrary,
          builder: (_, _) => expression_function_page.ExpressionFunctionPage(),
          detail: (
            redirect: expressionFunctionDetailRedirect,
            loader: expression_function_detail_page.loadLibrary,
            builder: () =>
                expression_function_detail_page.ExpressionFunctionDetailPage(),
          ),
        ),
      ],
    ),
    // A project itself has no page of its own: it opens on its first one.
    GoRoute(
      path: projectRoutePattern,
      redirect: (context, state) => projectLocation(
        NavigationEntry.attributes.route,
        state.pathParameters[projectIdParameter],
      ),
    ),
  ],
);
