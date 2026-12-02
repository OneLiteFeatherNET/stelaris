import 'package:async_redux/async_redux.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris/util/dispatch_ext.dart';

/// Deletes, or fails like a delete the backend refused.
class _DeleteAction extends ReduxAction<AppState> {
  _DeleteAction({required this.fail});

  final bool fail;

  @override
  Future<AppState?> reduce() async {
    if (fail) {
      final request = RequestOptions(path: '/item/1');
      throw DioException(
        requestOptions: request,
        response: Response(
          requestOptions: request,
          statusCode: 503,
          data: {'title': 'Service Unavailable', 'detail': 'Try later'},
        ),
        type: DioExceptionType.badResponse,
      );
    }
    return null;
  }
}

void main() {
  Future<bool?> deleteWith(WidgetTester tester, {required bool fail}) async {
    bool? deleted;
    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: Store<AppState>(initialState: const AppState()),
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async => deleted = await context.dispatchDelete(
                  _DeleteAction(fail: fail),
                ),
                child: const Text('delete'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('delete'));
    await tester.pumpAndSettle();
    return deleted;
  }

  testWidgets('a failed delete says why and reports false', (tester) async {
    final deleted = await deleteWith(tester, fail: true);

    expect(deleted, isFalse);
    expect(find.textContaining('Try later'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
  });

  testWidgets('a delete that goes through reports true quietly', (
    tester,
  ) async {
    final deleted = await deleteWith(tester, fail: false);

    expect(deleted, isTrue);
    expect(find.byType(SnackBar), findsNothing);
  });
}
