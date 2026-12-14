import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/font/font_actions.dart';
import 'package:stelaris/api/state/actions/item_actions.dart';
import 'package:stelaris/api/state/actions/advancement_actions.dart';
import 'package:stelaris/api/state/actions/attribute_actions.dart';
import 'package:stelaris/api/state/actions/block_state_actions.dart';
import 'package:stelaris/api/state/actions/expression/expression_function_actions.dart';
import 'package:stelaris/api/state/actions/expression/expression_actions.dart';
import 'package:stelaris/api/state/actions/sound/sound_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris/feature/project/project_gate.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris/util/routes.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Describes one list/detail route pair guarded by a detail redirect.
class _DetailRedirectCase {
  final String name;
  final String listPath;
  final GoRouterRedirect redirect;
  final ReduxAction<AppState> Function() selectAction;

  const _DetailRedirectCase({
    required this.name,
    required this.listPath,
    required this.redirect,
    required this.selectAction,
  });
}

final _detailCases = [
  _DetailRedirectCase(
    name: 'itemDetailRedirect',
    listPath: '/items',
    redirect: itemDetailRedirect,
    selectAction: () => SelectedItemAction(const ItemModel(uiName: 'Test')),
  ),
  _DetailRedirectCase(
    name: 'fontDetailRedirect',
    listPath: '/fonts',
    redirect: fontDetailRedirect,
    selectAction: () => SelectFontAction(const FontModel(uiName: 'Test')),
  ),
  _DetailRedirectCase(
    name: 'soundDetailRedirect',
    listPath: '/sound',
    redirect: soundDetailRedirect,
    selectAction: () => SelectSoundAction(SoundEventModel(uiName: 'Test')),
  ),
  _DetailRedirectCase(
    name: 'expressionDetailRedirect',
    listPath: '/expression',
    redirect: expressionDetailRedirect,
    selectAction: () =>
        SelectExpressionAction(const ExpressionModel(uiName: 'Test')),
  ),
  _DetailRedirectCase(
    name: 'advancementDetailRedirect',
    listPath: '/advancements',
    redirect: advancementDetailRedirect,
    selectAction: () =>
        SelectedAdvancementAction(const AdvancementModel(uiName: 'Test')),
  ),
  _DetailRedirectCase(
    name: 'attributeDetailRedirect',
    listPath: '/attributes',
    redirect: attributeDetailRedirect,
    selectAction: () =>
        SelectAttributeAction(const AttributeModel(uiName: 'Test')),
  ),
  _DetailRedirectCase(
    name: 'blockStateDetailRedirect',
    listPath: '/blockstates',
    redirect: blockStateDetailRedirect,
    selectAction: () =>
        SelectBlockStateAction(const BlockStateModel(uiName: 'Test')),
  ),
  _DetailRedirectCase(
    name: 'expressionFunctionDetailRedirect',
    listPath: '/expression-function',
    redirect: expressionFunctionDetailRedirect,
    selectAction: () => SelectExpressionFunctionAction(
      const ExpressionFunctionModel(uiName: 'Test'),
    ),
  ),
];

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

  for (final testCase in _detailCases) {
    group(testCase.name, () {
      final listPath = projectLocation(testCase.listPath, 'p');
      final detailPath = '$listPath/detail';

      GoRouter createRouter() => GoRouter(
        initialLocation: detailPath,
        redirect: testCase.redirect,
        routes: [
          GoRoute(
            path: '$projectRoutePattern${testCase.listPath}',
            builder: (context, state) => const Scaffold(body: Text('List')),
            routes: [
              GoRoute(
                path: 'detail',
                builder: (context, state) =>
                    const Scaffold(body: Text('Detail')),
              ),
            ],
          ),
        ],
      );

      testWidgets(
        'redirects to ${testCase.listPath} when nothing is selected',
        (tester) async {
          final store = Store<AppState>(initialState: const AppState());
          final router = createRouter();

          await tester.pumpWidget(_createApp(store, router));
          await tester.pumpAndSettle();

          expect(_currentLocation(router), listPath);
        },
      );

      testWidgets('stays on $detailPath when a model is selected', (
        tester,
      ) async {
        final store = Store<AppState>(initialState: const AppState());
        store.dispatch(testCase.selectAction());
        final router = createRouter();

        await tester.pumpWidget(_createApp(store, router));
        await tester.pumpAndSettle();

        expect(_currentLocation(router), detailPath);
      });
    });
  }
}
