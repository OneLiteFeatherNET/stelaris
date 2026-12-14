import 'package:async_redux/async_redux.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/base/page_header.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_detail_actions.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris_models/stelaris_models.dart';

void main() {
  const item = ItemModel(id: 'i1', uiName: 'Ruby Sword', key: 'ruby');
  final tabs = [
    DetailTab('general', (l10n) => 'General'),
    DetailTab('lore', (l10n) => 'Lore'),
  ];

  Future<void> pumpDetail(
    WidgetTester tester, {
    List<DetailTab>? withTabs,
  }) async {
    final router = GoRouter(
      initialLocation: '/projects/p/items/i1',
      routes: [
        GoRoute(
          path: '/projects/:projectId/items/:modelId',
          builder: (context, state) {
            final Widget header = PageHeader(
              title: 'Ruby Sword',
              actions: [
                ModelDetailActions<ItemModel>(
                  entry: NavigationEntry.items,
                  selectModel: (state) => state.selectedItem,
                  nameSelector: (m) => m.uiName,
                  keySelector: (m) => m.key ?? '',
                  tabs: withTabs,
                ),
              ],
            );
            return Scaffold(
              body: withTabs == null
                  ? header
                  : DefaultTabController(
                      length: withTabs.length,
                      child: Builder(
                        builder: (context) => Column(
                          children: [
                            header,
                            TabBar(
                              tabs: [
                                for (final tab in withTabs) Tab(text: tab.id),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
            );
          },
        ),
      ],
    );
    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: Store<AppState>(
          initialState: const AppState(selectedItem: item),
        ),
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<String?> copyLink(WidgetTester tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.tap(find.byKey(const Key('model_detail_copy_link')));
    await tester.pumpAndSettle();
    return copied;
  }

  testWidgets('copies the link to the model and says so', (tester) async {
    await pumpDetail(tester);

    final String? copied = await copyLink(tester);

    expect(copied, endsWith('/projects/p/items/i1'));
    expect(Uri.parse(copied!).hasQuery, isFalse);
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    expect(find.text(l10n.snackbar_link_copied), findsOneWidget);
  });

  testWidgets('the link opens on the tab shown now', (tester) async {
    await pumpDetail(tester, withTabs: tabs);
    await tester.tap(find.text('lore'));
    await tester.pumpAndSettle();

    final String? copied = await copyLink(tester);

    expect(copied, endsWith('/projects/p/items/i1?tab=lore'));
  });
}
