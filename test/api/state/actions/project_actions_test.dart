import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:async_redux/async_redux.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/project/project_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/expression_validation_state.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';

import '../../../support/fake_http_client_adapter.dart';

/// Answers every request with [json], but only once [release] completes, so
/// a test can act while a lookup is still under way.
class _HeldAdapter implements HttpClientAdapter {
  _HeldAdapter(this.json);

  final Object json;
  final Completer<void> release = Completer<void>();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await release.future;
    return ResponseBody.fromString(
      jsonEncode(json),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('SelectProjectAction', () {
    test(
      'updates selectedProject and clears all entity caches and selections',
      () {
        const projectA = Project(
          id: 'proj-a',
          displayName: 'Project A',
          key: 'PROJ_A',
        );
        const projectB = Project(
          id: 'proj-b',
          displayName: 'Project B',
          key: 'PROJ_B',
        );

        const existingItem = ItemModel(
          uiName: 'Item 1',
          id: 'i1',
          projectId: 'proj-a',
        );
        const existingFont = FontModel(
          uiName: 'Font 1',
          id: 'f1',
          projectId: 'proj-a',
        );
        const existingAdvancement = AdvancementModel(
          uiName: 'Notif 1',
          id: 'n1',
          projectId: 'proj-a',
        );
        const existingAttribute = AttributeModel(
          uiName: 'Attr 1',
          id: 'a1',
          projectId: 'proj-a',
        );
        final existingSound = SoundEventModel(
          uiName: 'Sound 1',
          id: 's1',
          projectId: 'proj-a',
        );

        final store = Store<AppState>(
          initialState: AppState(
            projects: const [projectA, projectB],
            selectedProject: projectA,
            items: const PaginatedResult<ItemModel>(
              items: [existingItem],
              totalItems: 1,
              totalPages: 1,
              currentPage: 1,
              pageSize: 10,
            ),
            fonts: const PaginatedResult<FontModel>(
              items: [existingFont],
              totalItems: 1,
              totalPages: 1,
              currentPage: 1,
              pageSize: 10,
            ),
            advancements: const PaginatedResult<AdvancementModel>(
              items: [existingAdvancement],
              totalItems: 1,
              totalPages: 1,
              currentPage: 1,
              pageSize: 10,
            ),
            attributes: const PaginatedResult<AttributeModel>(
              items: [existingAttribute],
              totalItems: 1,
              totalPages: 1,
              currentPage: 1,
              pageSize: 10,
            ),
            soundEvents: PaginatedResult<SoundEventModel>(
              items: [existingSound],
              totalItems: 1,
              totalPages: 1,
              currentPage: 1,
              pageSize: 10,
            ),
            selectedItem: existingItem,
            selectedFont: existingFont,
            selectedAdvancement: existingAdvancement,
            selectedAttribute: existingAttribute,
            selectedSoundEvent: existingSound,
          ),
        );

        store.dispatchSync(SelectProjectAction(projectB));

        expect(store.state.selectedProject, projectB);
        expect(store.state.items.items, isEmpty);
        expect(store.state.fonts.items, isEmpty);
        expect(store.state.advancements.items, isEmpty);
        expect(store.state.attributes.items, isEmpty);
        expect(store.state.soundEvents.items, isEmpty);
        expect(store.state.selectedItem, isNull);
        expect(store.state.selectedFont, isNull);
        expect(store.state.selectedAdvancement, isNull);
        expect(store.state.selectedAttribute, isNull);
        expect(store.state.selectedSoundEvent, isNull);
      },
    );

    test('clears the list and selection of every model kind', () {
      const projectB = Project(
        id: 'proj-b',
        displayName: 'Project B',
        key: 'PROJ_B',
      );
      AppState seeded<T extends ProjectContent<T>>(
        AppState state,
        ModelKind<T> kind,
        T model,
      ) => kind.withSelected(
        kind.withList(
          state,
          PaginatedResult<T>(
            items: [model],
            totalItems: 1,
            totalPages: 1,
            currentPage: 1,
            pageSize: 10,
          ),
        ),
        model,
      );
      var state = const AppState();
      state = seeded(state, attributeKind, const AttributeModel(uiName: 'a'));
      state = seeded(
        state,
        advancementKind,
        const AdvancementModel(uiName: 'a'),
      );
      state = seeded(state, itemKind, const ItemModel(uiName: 'a'));
      state = seeded(state, fontKind, const FontModel(uiName: 'a'));
      state = seeded(state, soundKind, SoundEventModel(uiName: 'a'));
      state = seeded(state, blockStateKind, const BlockStateModel(uiName: 'a'));
      state = seeded(state, expressionKind, const ExpressionModel(uiName: 'a'));
      state = seeded(
        state,
        expressionFunctionKind,
        const ExpressionFunctionModel(uiName: 'a'),
      );
      final store = Store<AppState>(initialState: state);

      store.dispatchSync(SelectProjectAction(projectB));

      for (final ModelKind kind in [
        attributeKind,
        advancementKind,
        itemKind,
        fontKind,
        soundKind,
        blockStateKind,
        expressionKind,
        expressionFunctionKind,
      ]) {
        expect(kind.of(store.state).items, isEmpty, reason: '${kind.entry}');
        expect(kind.selectedOf(store.state), isNull, reason: '${kind.entry}');
      }
    });

    test('clears the components of the selected item and the check of the '
        'formula, which belong to the project that was left', () {
      const projectB = Project(
        id: 'proj-b',
        displayName: 'Project B',
        key: 'PROJ_B',
      );
      final store = Store<AppState>(
        initialState: const AppState(
          selectedItemComponents: [
            ItemComponentDto(
              componentKey: 'minecraft:max_stack_size',
              value: 1,
            ),
          ],
          expressionValidation: ExpressionValidationState(
            expression: 'a',
            variables: ['a'],
            validation: ExpressionValidation(valid: true),
          ),
        ),
      );

      store.dispatchSync(SelectProjectAction(projectB));

      expect(store.state.selectedItemComponents, isEmpty);
      expect(store.state.expressionValidation, isNull);
    });
  });

  group('AddProjectAction', () {
    test('adds project to list and selects it by default', () async {
      const newProj = Project(
        id: 'proj-new',
        displayName: 'New Proj',
        key: 'key_new',
      );
      ApiService().projectApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json(newProj.toJson());

      final store = Store<AppState>(initialState: const AppState());
      await store.dispatchAndWait(AddProjectAction(newProj));

      expect(store.state.projects.length, 1);
      expect(store.state.projects.first, newProj);
      expect(store.state.selectedProject, newProj);
    });

    test(
      'adds project to list without selecting when select is false',
      () async {
        const existing = Project(
          id: 'proj-old',
          displayName: 'Old Proj',
          key: 'key_old',
        );
        const newProj = Project(
          id: 'proj-new',
          displayName: 'New Proj',
          key: 'key_new',
        );
        ApiService().projectApi.apiClient.dio.httpClientAdapter =
            FakeHttpClientAdapter.json(newProj.toJson());

        final store = Store<AppState>(
          initialState: const AppState(
            projects: [existing],
            selectedProject: existing,
          ),
        );
        await store.dispatchAndWait(AddProjectAction(newProj, select: false));

        expect(store.state.projects.length, 2);
        expect(store.state.projects.last, newProj);
        expect(store.state.selectedProject, existing);
      },
    );
  });

  group('UpdateProjectAction', () {
    test(
      'updates project in list and updates selectedProject if matched',
      () async {
        const orig = Project(id: 'proj-1', displayName: 'Original', key: 'k1');
        const updated = Project(
          id: 'proj-1',
          displayName: 'Updated',
          key: 'k1',
        );

        ApiService().projectApi.apiClient.dio.httpClientAdapter =
            FakeHttpClientAdapter.json(updated.toJson());

        final store = Store<AppState>(
          initialState: const AppState(projects: [orig], selectedProject: orig),
        );
        await store.dispatchAndWait(UpdateProjectAction(updated));

        expect(store.state.projects.first.displayName, 'Updated');
        expect(store.state.selectedProject?.displayName, 'Updated');
      },
    );

    test('appends updated project if not found in existing list', () async {
      const updated = Project(id: 'proj-1', displayName: 'Updated', key: 'k1');

      ApiService().projectApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json(updated.toJson());

      final store = Store<AppState>(initialState: const AppState());
      await store.dispatchAndWait(UpdateProjectAction(updated));

      expect(store.state.projects.length, 1);
      expect(store.state.projects.first.displayName, 'Updated');
    });
  });

  group('SetProjectPackIconAction', () {
    const p1 = Project(id: 'p1', displayName: 'P1', key: 'k1');
    const p2 = Project(id: 'p2', displayName: 'P2', key: 'k2');

    test('sets the icon of the project in the list and the selection', () {
      final store = Store<AppState>(
        initialState: const AppState(projects: [p1, p2], selectedProject: p1),
      );

      store.dispatch(SetProjectPackIconAction('p1', 'icon-1'));

      expect(store.state.projects, [
        p1.copyWith(packIconAssetId: 'icon-1'),
        p2,
      ]);
      expect(store.state.selectedProject?.packIconAssetId, 'icon-1');
    });

    test('removes the icon and leaves another selection alone', () {
      final withIcon = p1.copyWith(packIconAssetId: 'icon-1');
      final store = Store<AppState>(
        initialState: AppState(projects: [withIcon, p2], selectedProject: p2),
      );

      store.dispatch(SetProjectPackIconAction('p1', null));

      expect(store.state.projects.first.packIconAssetId, isNull);
      expect(store.state.selectedProject, p2);
    });
  });

  group('RemoveProjectAction', () {
    test(
      'removes project from list and unselects if currently selected',
      () async {
        const p1 = Project(id: 'p1', displayName: 'P1', key: 'k1');
        const p2 = Project(id: 'p2', displayName: 'P2', key: 'k2');

        ApiService().projectApi.apiClient.dio.httpClientAdapter =
            FakeHttpClientAdapter.json(p1.toJson());

        final store = Store<AppState>(
          initialState: const AppState(projects: [p1, p2], selectedProject: p1),
        );
        await store.dispatchAndWait(RemoveProjectAction(p1));

        expect(store.state.projects, [p2]);
        expect(store.state.selectedProject, isNull);
      },
    );
  });

  group('InitProjectAction', () {
    test('fetches projects and retains matching selectedProject', () async {
      const p1 = Project(id: 'p1', displayName: 'P1 Updated', key: 'k1');
      const p2 = Project(id: 'p2', displayName: 'P2', key: 'k2');
      const prevP1 = Project(id: 'p1', displayName: 'P1 Old', key: 'k1');

      final paginated = const PaginatedResult<Project>(
        items: [p1, p2],
        totalItems: 2,
        totalPages: 1,
        currentPage: 1,
        pageSize: 50,
      );

      ApiService().projectApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter.json(paginated.toJson((p) => p.toJson()));

      final store = Store<AppState>(
        initialState: const AppState(
          projects: [prevP1],
          selectedProject: prevP1,
        ),
      );
      await store.dispatchAndWait(InitProjectAction());

      expect(store.state.projects.length, 2);
      expect(store.state.selectedProject?.displayName, 'P1 Updated');
    });
  });

  group('EnsureProjectSelectedAction', () {
    const projectB = Project(id: 'B', displayName: 'B', key: 'B');

    test('takes a known project without fetching it', () async {
      ApiService().projectApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((_) => throw StateError('no fetch expected'));
      final store = Store<AppState>(
        initialState: const AppState(projects: [projectB]),
      );

      await store.dispatchAndWait(EnsureProjectSelectedAction('B'));

      expect(store.state.selectedProject, projectB);
    });

    test('keeps what was opened meanwhile when its lookup ends late', () async {
      // A shared detail link opens the project twice at once: once for the
      // list below the detail page, once for the model. The later lookup
      // must not select the project again, which would drop the model.
      final adapter = _HeldAdapter(projectB.toJson());
      ApiService().projectApi.apiClient.dio.httpClientAdapter = adapter;
      final store = Store<AppState>(initialState: const AppState());
      const attribute = AttributeModel(uiName: 'a', id: 'a1');

      final late = store.dispatchAndWait(EnsureProjectSelectedAction('B'));
      await Future<void>.delayed(Duration.zero);
      store.dispatch(SelectProjectAction(projectB));
      store.dispatch(SelectModelAction(attributeKind, attribute));
      adapter.release.complete();
      await late;

      expect(store.state.selectedProject, projectB);
      expect(store.state.selectedAttribute, attribute);
    });

    test('keeps another project chosen while its lookup ran', () async {
      final adapter = _HeldAdapter(projectB.toJson());
      ApiService().projectApi.apiClient.dio.httpClientAdapter = adapter;
      const projectA = Project(id: 'A', displayName: 'A', key: 'A');
      final store = Store<AppState>(initialState: const AppState());

      final late = store.dispatchAndWait(EnsureProjectSelectedAction('B'));
      await Future<void>.delayed(Duration.zero);
      store.dispatch(SelectProjectAction(projectA));
      adapter.release.complete();
      await late;

      expect(store.state.selectedProject, projectA);
    });
  });
}
