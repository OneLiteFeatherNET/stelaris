import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris/feature/project/project_gate.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris/util/routes.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../support/rebuilds.dart';

Widget _createApp(Store<AppState> store, GoRouter router) {
  return StoreProvider<AppState>(
    store: store,
    child: MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
}

String _currentLocation(GoRouter router) =>
    router.routerDelegate.currentConfiguration.uri.toString();

void main() {
  testWidgets(
    'projectSelectionRedirect sends user to /projects when selectedProject is null',
    (tester) async {
      final store = Store<AppState>(initialState: const AppState());
      final router = GoRouter(
        initialLocation: '/test',
        redirect: projectSelectionRedirect,
        routes: [
          GoRoute(
            path: '/test',
            builder: (context, state) =>
                const Scaffold(body: Text('Protected Content')),
          ),
          GoRoute(
            path: projectSelectionRoute,
            builder: (context, state) =>
                const Scaffold(body: Text('Project Selection Page')),
          ),
        ],
      );

      await tester.pumpWidget(_createApp(store, router));
      await tester.pumpAndSettle();

      expect(_currentLocation(router), projectSelectionRoute);
    },
  );

  group('projectSelectionRedirect', () {
    const project = Project(id: 'p', displayName: 'P', key: 'p');

    Future<GoRouter> pumpAt(
      WidgetTester tester,
      String location, {
      Project? selected,
    }) async {
      final store = Store<AppState>(
        initialState: AppState(selectedProject: selected),
      );
      final router = GoRouter(
        initialLocation: location,
        redirect: projectSelectionRedirect,
        routes: [
          GoRoute(
            path: projectSelectionRoute,
            builder: (context, state) => const Text('Projects'),
          ),
          GoRoute(
            path: '$projectRoutePattern/items',
            builder: (context, state) => const Text('Items'),
          ),
          GoRoute(
            path: '/test',
            builder: (context, state) => const Text('Test'),
          ),
        ],
      );
      await tester.pumpWidget(_createApp(store, router));
      await tester.pumpAndSettle();
      return router;
    }

    testWidgets('lets a page of a project through without a selection', (
      tester,
    ) async {
      // The page's gate selects the project, e.g. for a shared link.
      final router = await pumpAt(tester, '/projects/q/items');

      expect(_currentLocation(router), '/projects/q/items');
    });

    testWidgets('moves a page route without a project below the selected one', (
      tester,
    ) async {
      final router = await pumpAt(tester, '/items?id=1', selected: project);

      expect(_currentLocation(router), '/projects/p/items?id=1');
    });

    testWidgets('leaves other locations alone while a project is selected', (
      tester,
    ) async {
      final router = await pumpAt(tester, '/test', selected: project);

      expect(_currentLocation(router), '/test');
    });

    // A redirect reads the state without listening: a router that listened
    // would rebuild with all its pages on every action.
    testWidgets('a change elsewhere in the state leaves the router alone', (
      tester,
    ) async {
      await pumpAt(tester, '/test', selected: project);

      final rebuilds = await rebuildsOf<Router<Object>>(() async {
        tester
            .element(find.text('Test'))
            .dispatch(ChangeUnrelatedStateAction());
        await tester.pumpAndSettle();
      });

      expect(rebuilds, 0);
    });
  });

  testWidgets('the shell of a project gates its pages by the location', (
    tester,
  ) async {
    const project = Project(id: 'p', displayName: 'P', key: 'p');
    final store = Store<AppState>(
      initialState: const AppState(selectedProject: project),
    );
    final router = GoRouter(
      initialLocation: '/projects/p/items',
      routes: [
        ShellRoute(
          builder: projectPageShell,
          routes: [
            GoRoute(
              path: '$projectRoutePattern/items',
              builder: (context, state) => const Text('Item page'),
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(_createApp(store, router));
    await tester.pumpAndSettle();

    final ProjectGate gate = tester.widget(find.byType(ProjectGate));
    expect(gate.projectId, 'p');
    expect(find.text('Item page'), findsOneWidget);
  });
}
