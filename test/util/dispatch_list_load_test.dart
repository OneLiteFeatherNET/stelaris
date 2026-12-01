import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris/util/dispatch_ext.dart';

/// Fails like a list load the backend refused, or goes through.
class _LoadAction extends ReduxAction<AppState> {
  _LoadAction(this.runs, {required this.fail});

  final List<bool> runs;
  final bool fail;

  @override
  Future<AppState?> reduce() async {
    runs.add(fail);
    if (fail) {
      throw const UserException('The database is down').withDialog(false);
    }
    return null;
  }
}

void main() {
  late List<bool> runs;

  Future<void> pumpButton(
    WidgetTester tester,
    ReduxAction<AppState> Function() action,
  ) async {
    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: Store<AppState>(initialState: const AppState()),
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => context.dispatchListLoad(action),
                child: const Text('load'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('load'));
    await tester.pumpAndSettle();
  }

  setUp(() => runs = []);

  testWidgets('a failed load says why and tries again from the snack bar', (
    tester,
  ) async {
    var fail = true;
    await pumpButton(tester, () => _LoadAction(runs, fail: fail));

    expect(
      find.text('The list could not be loaded: The database is down'),
      findsOneWidget,
    );
    // The red error bar the other failures show.
    expect(find.byIcon(Icons.error_outline), findsOneWidget);

    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(runs, [true, false]);
  });

  testWidgets('a load that goes through shows nothing', (tester) async {
    await pumpButton(tester, () => _LoadAction(runs, fail: false));

    expect(find.byType(SnackBar), findsNothing);
    expect(runs, [false]);
  });
}
