import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/search_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/model_search_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/model/filter_option.dart';
import 'package:stelaris/feature/model/model_notes.dart';
import 'package:stelaris/feature/model/model_page.dart';
import 'package:stelaris/feature/model/model_sort_option.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';

import '../../test_model.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris/feature/model/model_copy.dart';
import 'package:stelaris/feature/project/dialog/switch_project_dialog.dart';

/// Wraps a [ModelPage] of [models] in the store it reads its search,
/// filters and sort order from. The search field itself lives in the
/// AppBar (see AppBarSearch), so tests drive the list through [store].
Widget createModelPage({
  required Store<AppState> store,
  required List<TestModel> models,
  bool Function(TestModel, FilterOption)? matchesFilter,
  List<FilterOption> filterOptions = const [],
  VoidCallback? onAdd,
  VoidCallback? onRefresh,
  bool isRefreshing = false,
  ModelNotes<TestModel>? notes,
  ModelCopy<TestModel>? copy,
  Type? loadAction,
  VoidCallback? onRetry,
}) {
  return StoreProvider<AppState>(
    store: store,
    child: MaterialApp(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ModelPage<TestModel>(
          entry: NavigationEntry.items,
          models: models,
          mapToDataModelItem: (m) => Text(m.name),
          deleteTitle: 'Delete test model',
          mapToDeleteSuccessfully: (_) => true,
          matchesFilter: matchesFilter ?? (_, _) => true,
          nameSelector: (m) => m.name,
          keySelector: (m) => m.internalId.toString(),
          notes: notes,
          copy: copy,
          projectKey: 'proj',
          filterOptions: filterOptions,
          onAdd: onAdd ?? () {},
          onModelTap: (_) {},
          onRefresh: onRefresh ?? () {},
          isRefreshing: isRefreshing,
          loadAction: loadAction,
          onRetry: onRetry,
        ),
      ),
    ),
  );
}

/// Fails like a first page the backend refused, as InitListAction reports it.
class _FailingLoadAction extends ReduxAction<AppState> {
  @override
  Future<AppState?> reduce() async =>
      throw const UserException('The database is down').withDialog(false);
}

/// Records the notes it was dispatched with, or fails like a rejected save.
class _RecordNotesAction extends ReduxAction<AppState> {
  _RecordNotesAction(this.saved, this.notes, {this.fail = false});

  final List<String?> saved;
  final String? notes;
  final bool fail;

  @override
  Future<AppState?> reduce() async {
    if (fail) throw const UserException('Save failed');
    saved.add(notes);
    return null;
  }
}

/// Records the copy it was dispatched with, or fails like a taken key.
class _RecordCopyAction extends ReduxAction<AppState> {
  _RecordCopyAction(
    this.copied,
    this.result, {
    this.fail = false,
    this.crash = false,
  });

  final List<CopyModelResult> copied;
  final CopyModelResult result;
  final bool fail;

  /// Throws a plain error, like a DioException from the API.
  final bool crash;

  @override
  Future<AppState?> reduce() async {
    if (fail) throw const UserException('Key already taken');
    if (crash) throw StateError('409 Conflict');
    copied.add(result);
    return null;
  }
}

/// Notes read from [TestModel.notes], saved through [update].
ModelNotes<TestModel> _testNotes(
  ReduxAction<AppState> Function(TestModel, String?) update,
) => ModelNotes(read: (m) => m.notes, update: update);

void main() {
  late Store<AppState> store;

  setUp(() => store = Store<AppState>(initialState: const AppState()));

  group('ModelPage filtering', () {
    const evenFilter = FilterOption('even', 'Even');

    final models = List.generate(
      5,
      (i) => TestModel(internalId: i, name: 'Model $i'),
    );

    testWidgets('a search query narrows the visible list', (tester) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));

      expect(find.text('Model 0'), findsOneWidget);
      expect(find.text('Model 4'), findsOneWidget);

      store.dispatch(UpdateSearchQueryAction('Model 2'));
      await tester.pumpAndSettle();

      expect(find.text('Model 2'), findsOneWidget);
      expect(find.text('Model 0'), findsNothing);
      expect(find.text('Model 4'), findsNothing);
    });

    testWidgets('an active filter narrows the visible list', (tester) async {
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: models,
          filterOptions: const [evenFilter],
          matchesFilter: (model, filter) =>
              filter.id != 'even' || model.internalId.isEven,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Model 1'), findsOneWidget);

      store.dispatch(ToggleSearchFilterAction(evenFilter));
      await tester.pumpAndSettle();

      expect(find.text('Model 0'), findsOneWidget);
      expect(find.text('Model 2'), findsOneWidget);
      expect(find.text('Model 4'), findsOneWidget);
      expect(find.text('Model 1'), findsNothing);
      expect(find.text('Model 3'), findsNothing);
    });

    testWidgets('registers its filter options with the store', (tester) async {
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: models,
          filterOptions: const [evenFilter],
        ),
      );
      await tester.pumpAndSettle();

      expect(store.state.modelSearch.availableFilters, [evenFilter]);
    });

    testWidgets('shows the section name and model count in the header', (
      tester,
    ) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));
      await tester.pumpAndSettle();

      expect(find.text('Items (5)'), findsOneWidget);
    });

    testWidgets('the add action calls onAdd', (tester) async {
      var added = false;
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: models,
          onAdd: () => added = true,
        ),
      );

      await tester.tap(find.byIcon(Icons.add));

      expect(added, isTrue);
    });
  });

  group('ModelPage empty states', () {
    // Same empty-state copy (empty_data_header/empty_data_subHeader) the
    // other, not-yet-migrated pages already use for their "nothing to
    // show" case — reused here rather than inventing new strings.
    const emptyHeader = 'No data selected';

    testWidgets(
      'shows the shared empty-data hint when there are no models at all',
      (tester) async {
        await tester.pumpWidget(createModelPage(store: store, models: const []));

        expect(find.text(emptyHeader), findsOneWidget);
      },
    );

    testWidgets('a search without matches offers to reset it', (
      tester,
    ) async {
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: [TestModel(internalId: 1, name: 'Model 1')],
        ),
      );

      store.dispatch(UpdateSearchQueryAction('nope'));
      await tester.pumpAndSettle();

      expect(find.text('No matches'), findsOneWidget);
      expect(find.text(emptyHeader), findsNothing);

      await tester.tap(find.text('Reset search'));
      await tester.pumpAndSettle();

      expect(store.state.modelSearch.query, '');
      expect(find.text('Model 1'), findsOneWidget);
    });
  });

  group('ModelPage sorting', () {
    // Dates deliberately don't align with alphabetical order, so a
    // date-based sort is distinguishable from the name-based default.
    final models = [
      TestModel(
        internalId: 1,
        name: 'Alpha',
        creationDate: DateTime(2024, 2, 1),
      ),
      TestModel(
        internalId: 2,
        name: 'Bravo',
        creationDate: DateTime(2024, 3, 1),
      ),
      TestModel(
        internalId: 3,
        name: 'Charlie',
        creationDate: DateTime(2024, 1, 1),
      ),
    ];

    List<String> visibleNameOrder(WidgetTester tester) {
      return tester
          .widgetList<Text>(find.byType(Text))
          .map((text) => text.data)
          .whereType<String>()
          .where(['Alpha', 'Bravo', 'Charlie'].contains)
          .toList();
    }

    Future<void> sortBy(
      WidgetTester tester,
      SortField field,
      SortDirection direction,
    ) async {
      store.dispatch(UpdateSearchSortAction(field, direction));
      await tester.pumpAndSettle();
    }

    testWidgets('defaults to name ascending', (tester) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));
      await tester.pumpAndSettle();

      expect(visibleNameOrder(tester), ['Alpha', 'Bravo', 'Charlie']);
    });

    testWidgets('name descending reverses the default order', (tester) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));

      await sortBy(tester, SortField.name, SortDirection.descending);

      expect(visibleNameOrder(tester), ['Charlie', 'Bravo', 'Alpha']);
    });

    testWidgets('sorts by creation date, oldest first', (tester) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));

      await sortBy(tester, SortField.createdAt, SortDirection.ascending);

      expect(visibleNameOrder(tester), ['Charlie', 'Alpha', 'Bravo']);
    });

    testWidgets('sorts by creation date, newest first', (tester) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));

      await sortBy(tester, SortField.createdAt, SortDirection.descending);

      expect(visibleNameOrder(tester), ['Bravo', 'Alpha', 'Charlie']);
    });

    testWidgets('keeps undated models last in both creation-date directions', (
      tester,
    ) async {
      final withUndated = [
        TestModel(
          internalId: 1,
          name: 'Alpha',
          creationDate: DateTime(2024, 2, 1),
        ),
        TestModel(internalId: 2, name: 'Bravo'), // no creationDate
        TestModel(
          internalId: 3,
          name: 'Charlie',
          creationDate: DateTime(2024, 1, 1),
        ),
      ];

      await tester.pumpWidget(
        createModelPage(store: store, models: withUndated),
      );

      // Oldest first: Bravo (no date) must stay last, not first.
      await sortBy(tester, SortField.createdAt, SortDirection.ascending);
      expect(visibleNameOrder(tester), ['Charlie', 'Alpha', 'Bravo']);

      // Newest first: Bravo (no date) must still stay last.
      await sortBy(tester, SortField.createdAt, SortDirection.descending);
      expect(visibleNameOrder(tester), ['Alpha', 'Charlie', 'Bravo']);
    });
  });

  group('ModelPage refresh', () {
    final models = [TestModel(internalId: 1, name: 'Model 1')];

    testWidgets('forwards a tap on the refresh button to onRefresh', (
      tester,
    ) async {
      var tapped = false;
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: models,
          onRefresh: () => tapped = true,
        ),
      );

      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('shows a spinner in the refresh action while refreshing', (
      tester,
    ) async {
      await tester.pumpWidget(
        createModelPage(store: store, models: models, isRefreshing: true),
      );

      expect(find.byIcon(Icons.refresh), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  group('ModelPage search section', () {
    final models = [
      TestModel(internalId: 1, name: 'Ruby'),
      TestModel(internalId: 2, name: 'Emerald'),
    ];

    testWidgets('the search also matches the key', (tester) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));

      // The helper's keySelector is the internal id.
      store.dispatch(UpdateSearchQueryAction('2'));
      await tester.pumpAndSettle();

      expect(find.text('Emerald'), findsOneWidget);
      expect(find.text('Ruby'), findsNothing);
    });

    testWidgets('the search also matches the whole notes', (tester) async {
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: [
            TestModel(
              internalId: 1,
              name: 'Ruby',
              notes: 'Boss drop\nOnly given out in the nether',
            ),
            TestModel(internalId: 2, name: 'Emerald'),
          ],
          notes: _testNotes((_, notes) => _RecordNotesAction([], notes)),
        ),
      );

      store.dispatch(UpdateSearchQueryAction('nether'));
      await tester.pumpAndSettle();

      expect(find.text('Ruby'), findsOneWidget);
      expect(find.text('Emerald'), findsNothing);
    });

    testWidgets('a search typed in another section is dropped', (tester) async {
      store = Store<AppState>(
        initialState: const AppState(
          modelSearch: ModelSearchState(
            section: NavigationEntry.font,
            query: 'ruby',
          ),
        ),
      );

      await tester.pumpWidget(createModelPage(store: store, models: models));
      await tester.pumpAndSettle();

      expect(store.state.modelSearch.query, '');
      expect(store.state.modelSearch.section, NavigationEntry.items);
      expect(find.text('Emerald'), findsOneWidget);
    });
  });

  group('ModelPage notes', () {
    final models = [
      TestModel(internalId: 1, name: 'Ruby', notes: 'Boss drop'),
    ];

    Future<void> openNotesDialog(WidgetTester tester) async {
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Edit notes'));
      await tester.pumpAndSettle();
    }

    testWidgets('the card menu offers no notes edit without notes', (
      tester,
    ) async {
      await tester.pumpWidget(createModelPage(store: store, models: models));

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      expect(find.text('Edit notes'), findsNothing);
    });

    testWidgets('editing the notes from the card saves and closes', (
      tester,
    ) async {
      final saved = <String?>[];
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: models,
          notes: _testNotes((_, notes) => _RecordNotesAction(saved, notes)),
        ),
      );

      await openNotesDialog(tester);
      expect(find.text('Notes for Ruby'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Boss drop\nNether only');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(saved, ['Boss drop\nNether only']);
      expect(find.text('Notes for Ruby'), findsNothing);
    });

    testWidgets('a failed save keeps the dialog open', (tester) async {
      final saved = <String?>[];
      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: models,
          notes: _testNotes(
            (_, notes) => _RecordNotesAction(saved, notes, fail: true),
          ),
        ),
      );

      await openNotesDialog(tester);
      await tester.enterText(find.byType(TextField), 'Changed');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Notes for Ruby'), findsOneWidget);
    });
  });

  group('ModelPage copying', () {
    const project = Project(id: 'p1', displayName: 'Lobby', key: 'lobby');
    const other = Project(id: 'p2', displayName: 'Arena', key: 'arena');
    final models = [TestModel(internalId: 7, name: 'Ruby')];

    Store<AppState> projectStore() => Store<AppState>(
      initialState: const AppState().copyWith(
        selectedProject: project,
        projects: const [project, other],
      ),
    );

    ModelCopy<TestModel> recordingCopy(
      List<CopyModelResult> copied, {
      bool fail = false,
      bool crash = false,
    }) => ModelCopy(
      title: (l10n) => l10n.dialog_item_copy,
      action: (_, result) =>
          _RecordCopyAction(copied, result, fail: fail, crash: crash),
    );

    Future<void> openCopyDialog(WidgetTester tester) async {
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();
    }

    testWidgets('the card menu offers no copy without copying', (tester) async {
      await tester.pumpWidget(createModelPage(store: projectStore(), models: models));

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      expect(find.text('Copy'), findsNothing);
    });

    testWidgets('copying within the project confirms it', (tester) async {
      final copied = <CopyModelResult>[];
      await tester.pumpWidget(
        createModelPage(store: projectStore(), models: models, copy: recordingCopy(copied)),
      );

      await openCopyDialog(tester);
      expect(find.text('Copy item'), findsOneWidget);
      expect(find.text('lobby:7-copy'), findsOneWidget);

      await tester.tap(find.text('Copy').last);
      await tester.pumpAndSettle();

      expect(copied.single.name, 'Ruby (Copy)');
      expect(copied.single.targetProject, project);
      expect(find.text('Copied'), findsOneWidget);
    });

    testWidgets('copying into another project offers to switch', (tester) async {
      final copied = <CopyModelResult>[];
      await tester.pumpWidget(
        createModelPage(store: projectStore(), models: models, copy: recordingCopy(copied)),
      );

      await openCopyDialog(tester);
      await tester.tap(find.text('Lobby (lobby)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arena (arena)').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy').last);
      await tester.pumpAndSettle();

      expect(copied.single.targetProject, other);
      expect(find.text('Copied to Arena'), findsOneWidget);
      expect(find.text('Switch project'), findsOneWidget);
    });

    testWidgets('a failed copy keeps the dialog open', (tester) async {
      await tester.pumpWidget(
        createModelPage(
          store: projectStore(),
          models: models,
          copy: recordingCopy([], fail: true),
        ),
      );

      await openCopyDialog(tester);
      await tester.tap(find.text('Copy').last);
      await tester.pumpAndSettle();

      expect(find.text('Copy item'), findsOneWidget);
      expect(find.text('Copied'), findsNothing);
    });

    testWidgets('a copy that throws keeps the dialog open and usable', (
      tester,
    ) async {
      await tester.pumpWidget(
        createModelPage(
          store: projectStore(),
          models: models,
          copy: recordingCopy([], crash: true),
        ),
      );

      await openCopyDialog(tester);
      await tester.tap(find.text('Copy').last);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Copy item'), findsOneWidget);
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('"Switch project" still works after the card is gone', (
      tester,
    ) async {
      final store = projectStore();
      await tester.pumpWidget(
        createModelPage(store: store, models: models, copy: recordingCopy([])),
      );

      await openCopyDialog(tester);
      await tester.tap(find.text('Lobby (lobby)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arena (arena)').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy').last);
      await tester.pumpAndSettle();

      // The card that opened the dialog leaves, e.g. after a list refresh.
      await tester.pumpWidget(
        createModelPage(store: store, models: const [], copy: recordingCopy([])),
      );
      await tester.pump();

      await tester.tap(find.text('Switch project'));
      await tester.pumpAndSettle();

      expect(find.byType(SwitchProjectDialog), findsOneWidget);
    });

    testWidgets('the "Copied to" snackbar goes away on its own', (tester) async {
      await tester.pumpWidget(
        createModelPage(store: projectStore(), models: models, copy: recordingCopy([])),
      );

      await openCopyDialog(tester);
      await tester.tap(find.text('Lobby (lobby)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arena (arena)').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy').last);
      await tester.pumpAndSettle();
      expect(find.text('Copied to Arena'), findsOneWidget);

      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();

      expect(find.text('Copied to Arena'), findsNothing);
    });
  });

  group('a failed first load', () {
    testWidgets('says why instead of the empty list and loads again', (
      tester,
    ) async {
      final store = Store<AppState>(initialState: const AppState());
      var retries = 0;
      await store.dispatchAndWait(_FailingLoadAction());

      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: const [],
          loadAction: _FailingLoadAction,
          onRetry: () => retries++,
        ),
      );
      await tester.pump();

      expect(find.text('The list could not be loaded'), findsOneWidget);
      expect(find.text('The database is down'), findsOneWidget);
      expect(find.text('No data selected'), findsNothing);
      await tester.tap(find.text('Try again'));
      expect(retries, 1);
    });

    testWidgets('shows the loaded models even when a load failed', (
      tester,
    ) async {
      final store = Store<AppState>(initialState: const AppState());
      await store.dispatchAndWait(_FailingLoadAction());

      await tester.pumpWidget(
        createModelPage(
          store: store,
          models: [TestModel(name: 'Kept', internalId: 1)],
          loadAction: _FailingLoadAction,
        ),
      );
      await tester.pump();

      expect(find.text('Kept'), findsOneWidget);
      expect(find.byKey(const Key('model_page_load_failed')), findsNothing);
    });
  });
}
