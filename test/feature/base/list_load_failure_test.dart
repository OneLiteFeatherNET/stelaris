import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/base/list_load_failure.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';

/// Fails like a list load the backend refused, with [reason] when given.
class _FailingLoad extends ReduxAction<AppState> {
  _FailingLoad([this.reason]);

  final String? reason;

  @override
  Future<AppState?> reduce() async =>
      throw UserException(reason).withDialog(false);
}

void main() {
  Future<void> pump(
    WidgetTester tester,
    Store<AppState> store, {
    VoidCallback? onRetry,
  }) async {
    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: store,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) =>
                  ListLoadFailure.failed(context, _FailingLoad)
                  ? ListLoadFailure(loadAction: _FailingLoad, onRetry: onRetry)
                  : const Text('list'),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('says why the load failed and loads again', (tester) async {
    final store = Store<AppState>(initialState: const AppState());
    var retries = 0;
    await store.dispatchAndWait(_FailingLoad('The database is down'));

    await pump(tester, store, onRetry: () => retries++);

    expect(find.text('The list could not be loaded'), findsOneWidget);
    expect(find.text('The database is down'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retries, 1);
  });

  testWidgets('falls back to a hint without a reason', (tester) async {
    final store = Store<AppState>(initialState: const AppState());
    await store.dispatchAndWait(_FailingLoad());

    await pump(tester, store);

    expect(
      find.text(
        'The server did not answer. Check the connection and try again.',
      ),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('is not shown when the load went through', (tester) async {
    await pump(tester, Store<AppState>(initialState: const AppState()));

    expect(find.text('list'), findsOneWidget);
  });
}
