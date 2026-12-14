import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/model_kinds.dart';
import 'package:stelaris/feature/model/model_gate.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../../support/held_http_client_adapter.dart';
import '../../support/recording_http_client_adapter.dart';
import '../../support/rebuilds.dart';

// All model APIs share one client, so the adapter is set through any of them.
void main() {
  const project = Project(id: 'p', displayName: 'P', key: 'p');
  const listLocation = '/projects/p/attributes';

  Future<(GoRouter, Store<AppState>)> pumpAt(
    WidgetTester tester,
    String location, {
    AppState state = const AppState(selectedProject: project),
  }) async {
    final store = Store<AppState>(initialState: state);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(
          path: '/projects/:projectId/attributes',
          builder: (context, state) => const Scaffold(body: Text('List')),
          routes: [
            GoRoute(
              path: ':modelId',
              builder: (context, state) => Scaffold(
                body: ModelGate(
                  kind: attributeKind,
                  id: state.pathParameters['modelId']!,
                  listLocation: listLocation,
                  child: const Text('Detail'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: store,
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    return (router, store);
  }

  /// Lets the request through dio finish, which runs outside the fake clock.
  Future<void> settleRequest(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the page right away when the model is selected', (
    tester,
  ) async {
    final adapter = RecordingHttpClientAdapter(const <String, Object>{});
    ApiService().itemApi.apiClient.dio.httpClientAdapter = adapter;

    await pumpAt(
      tester,
      '$listLocation/a1',
      state: const AppState(
        selectedProject: project,
        selectedAttribute: AttributeModel(uiName: 'A', id: 'a1'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Detail'), findsOneWidget);
    expect(adapter.lastRequest, isNull);
  });

  testWidgets('a change elsewhere in the state leaves the gate as it is', (
    tester,
  ) async {
    final (_, store) = await pumpAt(
      tester,
      '$listLocation/a1',
      state: const AppState(
        selectedProject: project,
        selectedAttribute: AttributeModel(uiName: 'A', id: 'a1'),
      ),
    );
    await tester.pumpAndSettle();

    final rebuilds = await rebuildsOf<ModelGate>(() async {
      store.dispatch(ChangeUnrelatedStateAction());
      await tester.pumpAndSettle();
    });

    expect(rebuilds, 0);
  });

  testWidgets('loads and selects the named model of the project before '
      'showing the page, as after a reload', (tester) async {
    final adapter = RecordingHttpClientAdapter(
      const AttributeModel(uiName: 'A', id: 'a1', projectId: 'p').toJson(),
    );
    ApiService().itemApi.apiClient.dio.httpClientAdapter = adapter;

    final (_, store) = await pumpAt(tester, '$listLocation/a1');

    expect(find.text('Detail'), findsNothing);

    await settleRequest(tester);

    expect(adapter.lastRequest!.uri.path, endsWith('/project/p/attribute/a1'));
    expect(store.state.selectedAttribute?.id, 'a1');
    expect(find.text('Detail'), findsOneWidget);
  });

  testWidgets('says which kind of model it opens while it loads', (
    tester,
  ) async {
    final held = HeldHttpClientAdapter();
    ApiService().itemApi.apiClient.dio.httpClientAdapter = held;
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    await pumpAt(tester, '$listLocation/a1');
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(l10n.gate_opening_attribute), findsOneWidget);

    held.release(
      const AttributeModel(uiName: 'A', id: 'a1', projectId: 'p').toJson(),
    );
    await settleRequest(tester);

    expect(find.text(l10n.gate_opening_attribute), findsNothing);
    expect(find.text('Detail'), findsOneWidget);
  });

  testWidgets('replaces another selected model with the named one', (
    tester,
  ) async {
    ApiService().itemApi.apiClient.dio.httpClientAdapter =
        RecordingHttpClientAdapter(
          const AttributeModel(uiName: 'B', id: 'b1', projectId: 'p').toJson(),
        );

    final (_, store) = await pumpAt(
      tester,
      '$listLocation/b1',
      state: const AppState(
        selectedProject: project,
        selectedAttribute: AttributeModel(uiName: 'A', id: 'a1'),
      ),
    );

    // The other model's page must not show while the named one loads.
    expect(find.text('Detail'), findsNothing);

    await settleRequest(tester);

    expect(store.state.selectedAttribute?.id, 'b1');
    expect(find.text('Detail'), findsOneWidget);
  });

  testWidgets('sends the person to the list when the model is out of reach', (
    tester,
  ) async {
    ApiService().itemApi.apiClient.dio.httpClientAdapter =
        RecordingHttpClientAdapter(const <String, Object>{}, statusCode: 404);

    final (router, _) = await pumpAt(tester, '$listLocation/missing');
    await settleRequest(tester);

    expect(
      router.routerDelegate.currentConfiguration.uri.toString(),
      listLocation,
    );
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    expect(find.text(l10n.snackbar_model_not_found), findsOneWidget);
  });

  /// Goes to the detail of a1 with its load held open, so a test can act
  /// while it is under way.
  Future<(GoRouter, Store<AppState>, HeldHttpClientAdapter)> pumpWhileLoading(
    WidgetTester tester,
  ) async {
    final held = HeldHttpClientAdapter();
    ApiService().itemApi.apiClient.dio.httpClientAdapter = held;
    final (router, store) = await pumpAt(tester, '$listLocation/a1');
    await tester.pump();
    return (router, store, held);
  }

  /// Lets the held load of a1 answer, see [pumpWhileLoading].
  Future<void> finishLoad(WidgetTester tester, HeldHttpClientAdapter held) {
    held.release(
      const AttributeModel(uiName: 'A', id: 'a1', projectId: 'p').toJson(),
    );
    return settleRequest(tester);
  }

  testWidgets('a load that ends late keeps a model chosen meanwhile', (
    tester,
  ) async {
    final (_, store, held) = await pumpWhileLoading(tester);
    // Picked from the palette, say, while the linked one still loads.
    store.dispatch(
      SelectModelAction(
        attributeKind,
        const AttributeModel(uiName: 'B', id: 'b1', projectId: 'p'),
      ),
    );
    await tester.pump();

    await finishLoad(tester, held);

    expect(store.state.selectedAttribute?.id, 'b1');
  });

  testWidgets('a second ask for a model that still loads is no failure', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final (router, _, held) = await pumpWhileLoading(tester);
    // Away and back while the first load is under way: the new gate asks
    // again, and that ask is dropped as the same model loads already.
    router.go(listLocation);
    await tester.pumpAndSettle();
    router.go('$listLocation/a1');
    // The spinner never stands still, so pump past the page transition.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text(l10n.snackbar_model_not_found), findsNothing);
    expect(
      router.routerDelegate.currentConfiguration.uri.toString(),
      '$listLocation/a1',
    );

    await finishLoad(tester, held);

    expect(find.text('Detail'), findsOneWidget);
  });
}
