import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/project/switch_to_project.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris/l10n/app_localizations_en.dart';
import 'package:stelaris_models/stelaris_models.dart';

void main() {
  const current = Project(id: 'p', displayName: 'P', key: 'p');
  const target = Project(id: 'q', displayName: 'Q', key: 'q');
  final l10n = AppLocalizationsEn();

  late Store<AppState> store;

  Future<void> pump(
    WidgetTester tester,
    AppState state, {
    Project? from = current,
  }) async {
    store = Store<AppState>(initialState: state);
    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: store,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => switchToProject(context, from, target),
                child: const Text('switch'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> confirmSwitch(WidgetTester tester) async {
    await tester.tap(find.text('switch'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.dialog_project_switch_confirm));
    await tester.pumpAndSettle();
  }

  testWidgets('switches right away when no project is open', (tester) async {
    await pump(tester, const AppState(), from: null);

    await tester.tap(find.text('switch'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(store.state.selectedProject, target);
  });

  testWidgets('switches after the confirmation when nothing is unsaved', (
    tester,
  ) async {
    await pump(tester, const AppState(selectedProject: current));

    await confirmSwitch(tester);

    expect(find.byType(AlertDialog), findsNothing);
    expect(store.state.selectedProject, target);
  });

  testWidgets('keeps the project when unsaved edits are not given up', (
    tester,
  ) async {
    await pump(
      tester,
      const AppState(
        selectedProject: current,
        unsavedChanges: NavigationEntry.items,
      ),
    );

    await confirmSwitch(tester);
    await tester.tap(find.byKey(const Key('unsaved_dialog_cancel')));
    await tester.pumpAndSettle();

    expect(store.state.selectedProject, current);
    expect(store.state.unsavedChanges, NavigationEntry.items);
  });

  testWidgets('switches once unsaved edits are discarded', (tester) async {
    await pump(
      tester,
      const AppState(
        selectedProject: current,
        unsavedChanges: NavigationEntry.items,
      ),
    );

    await confirmSwitch(tester);
    await tester.tap(find.byKey(const Key('unsaved_dialog_discard')));
    await tester.pumpAndSettle();

    expect(store.state.selectedProject, target);
  });

  group('on a page of a project', () {
    Future<GoRouter> pumpAt(WidgetTester tester, String location) async {
      store = Store<AppState>(
        initialState: const AppState(selectedProject: current),
      );
      Widget page(BuildContext context, GoRouterState state) => Scaffold(
        body: TextButton(
          onPressed: () => switchToProject(context, null, target),
          child: const Text('switch'),
        ),
      );
      final router = GoRouter(
        initialLocation: location,
        routes: [
          GoRoute(
            path: '/projects/:projectId/attributes',
            builder: page,
            routes: [GoRoute(path: 'detail', builder: page)],
          ),
          GoRoute(path: '/projects/:projectId/assets/models', builder: page),
        ],
      );
      await tester.pumpWidget(
        StoreProvider<AppState>(
          store: store,
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      return router;
    }

    String locationOf(GoRouter router) =>
        router.routerDelegate.currentConfiguration.uri.toString();

    testWidgets('moves on to the same page of the new project', (tester) async {
      final router = await pumpAt(tester, '/projects/p/attributes');

      await tester.tap(find.text('switch'));
      await tester.pumpAndSettle();

      expect(store.state.selectedProject, target);
      expect(locationOf(router), '/projects/q/attributes');
    });

    testWidgets('moves from a detail page to the list of the new project', (
      tester,
    ) async {
      // The model belongs to the old project, so there is no detail to keep.
      final router = await pumpAt(tester, '/projects/p/attributes/detail');

      await tester.tap(find.text('switch'));
      await tester.pumpAndSettle();

      expect(locationOf(router), '/projects/q/attributes');
    });

    testWidgets('drops the asset an asset page showed', (tester) async {
      final router = await pumpAt(tester, '/projects/p/assets/models?id=1');

      await tester.tap(find.text('switch'));
      await tester.pumpAndSettle();

      expect(locationOf(router), '/projects/q/assets/models');
    });
  });
}
