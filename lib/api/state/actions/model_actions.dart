import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/state/actions/copy_model_action.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/actions/unsaved_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Everything the shared actions need to know about one kind of model: its
/// list (see [ModelList]), its selection and the page it is edited on. The
/// project and notes are written through [ProjectContent].
///
/// Each kind describes itself once, in `model_kinds.dart`, and the actions
/// below take that description: `AddModelAction(itemKind, item)`. Actions
/// of different kinds don't block each other, as their type differs by
/// [T] (`AddModelAction<ItemModel>`).
class ModelKind<T extends ProjectContent<T>> extends ModelList<T> {
  ModelKind({
    required super.of,
    required super.withList,
    required super.api,
    required this.selectedOf,
    required this.withSelected,
    required this.entry,
    AppState Function(AppState state)? resetSelectionState,
    T Function(T saved, T local)? keepLoaded,
  }) : resetSelectionState = resetSelectionState ?? _unchanged,
       keepLoaded = keepLoaded ?? _saved;

  /// Reads the selection from the state.
  final T? Function(AppState state) selectedOf;

  /// Writes [model] as the selection, null clears it.
  final AppState Function(AppState state, T? model) withSelected;

  /// The page the kind is edited on, whose unsaved edits the actions track.
  final NavigationEntry entry;

  /// Drops what belongs to the selection but lives beside it in the state,
  /// such as an item's loaded components. Applied whenever another model
  /// becomes the selection or it is cleared.
  final AppState Function(AppState state) resetSelectionState;

  /// The selection after a save: [saved], the backend's response, with what
  /// [local] holds that the response leaves out. The update response only
  /// carries the form fields; relationships with their own endpoints, such
  /// as a font's characters, are kept from the loaded selection.
  final T Function(T saved, T local) keepLoaded;

  /// [model], assigned to the open project when it isn't to any. A model
  /// without a project would be sent to the route without the `project/…`
  /// prefix.
  T inOpenProject(T model, AppState state) {
    final String? projectId = state.selectedProject?.id;
    return model.projectId == null && projectId != null
        ? model.withProjectId(projectId)
        : model;
  }

  /// [state] with nothing of this kind loaded or selected, as when another
  /// project opens.
  AppState cleared(AppState state) => resetSelectionState(
    withSelected(
      withList(
        state,
        PaginatedResult<T>(
          items: <T>[],
          totalItems: 0,
          totalPages: 0,
          currentPage: 1,
          pageSize: 0,
        ),
      ),
      null,
    ),
  );

  /// Loads the model with [id] and selects it, see [OpenModelAction]. Built
  /// here, where [T] is known, for callers that hold any kind of model.
  OpenModelAction<T> open(String id) => OpenModelAction<T>(this, id);

  static AppState _unchanged(AppState state) => state;

  static T _saved<T>(T saved, T local) => saved;
}

/// Selects [model] for its detail page. The page's unsaved edits go with the
/// previous selection.
class SelectModelAction<T extends ProjectContent<T>>
    extends ReduxAction<AppState> {
  SelectModelAction(this.kind, this.model);

  final ModelKind<T> kind;
  final T model;

  @override
  AppState reduce() => kind
      .resetSelectionState(kind.withSelected(state, model))
      .clearUnsavedChanges(kind.entry);
}

/// Clears the selection when the detail page is left.
class RemoveSelectModelAction<T extends ProjectContent<T>>
    extends ReduxAction<AppState> {
  RemoveSelectModelAction(this.kind);

  final ModelKind<T> kind;

  @override
  AppState? reduce() {
    if (kind.selectedOf(state) == null) return null;
    return kind
        .resetSelectionState(kind.withSelected(state, null))
        .clearUnsavedChanges(kind.entry);
  }
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [ModelDatabaseUpdate].
class UpdateModelAction<T extends ProjectContent<T>>
    extends ReduxAction<AppState> {
  UpdateModelAction(this.kind, this.newEntry);

  final ModelKind<T> kind;
  final T newEntry;

  @override
  AppState reduce() =>
      kind.withSelected(state, newEntry).copyWith(unsavedChanges: kind.entry);
}

/// Creates [model] in the backend, in the open project when it names none,
/// adds the backend's copy to the list and selects it.
class AddModelAction<T extends ProjectContent<T>> extends ReduxAction<AppState>
    with NonReentrant {
  AddModelAction(this.kind, this.model);

  final ModelKind<T> kind;
  final T model;

  @override
  Future<AppState?> reduce() async {
    final T added = await kind.api().add(kind.inOpenProject(model, state));
    final AppState listed = kind.withList(state, kind.of(state).adding(added));
    return kind.resetSelectionState(kind.withSelected(listed, added));
  }
}

/// Copies [source] as described by [result]. The copy joins the list only
/// when it landed in the open project; the selection is left alone.
class CopyModelsAction<T extends ProjectContent<T>>
    extends ReduxAction<AppState>
    with NonReentrant, CopyModelAction {
  CopyModelsAction(this.kind, this.source, this.result);

  final ModelKind<T> kind;
  final T source;
  @override
  final CopyModelResult result;

  @override
  Future<AppState?> reduce() async {
    final String? projectId = sourceProjectId(source.projectId);
    final T copied = await kind.api().copy(
      projectId == null ? source : source.withProjectId(projectId),
      targetProjectId: result.targetProjectId,
      targetName: result.name,
      targetKey: result.key,
      relations: result.relations,
    );
    if (!copiesIntoOpenProject) return null;
    return kind.withList(
      state,
      kind.of(state).adding(copied.withProjectId(result.targetProjectId)),
    );
  }
}

/// Deletes [model] in the backend and drops it from the list.
class RemoveModelAction<T extends ProjectContent<T>>
    extends ReduxAction<AppState> {
  RemoveModelAction(this.kind, this.model);

  final ModelKind<T> kind;
  final T model;

  @override
  Future<AppState?> reduce() async {
    final String? projectId = state.selectedProject?.id;
    await kind.api().remove(kind.inOpenProject(model, state));
    final PaginatedResult<T>? reloadedPage = await reloadLastPage(
      kind.of(state),
      (page, size) =>
          kind.api().getPage(page: page, size: size, projectId: projectId),
    );

    // The selection stays: when deleting from the detail page, that page is
    // still mounted during its exit transition and reads it. The page's
    // onDispose clears it.
    final PaginatedResult<T> removed = kind
        .of(state)
        .removingWhere((element) => element.id == model.id);
    // A page of the project that was left doesn't continue the list
    final bool sameProject = state.selectedProject?.id == projectId;
    return kind.withList(
      state,
      reloadedPage == null || !sameProject
          ? removed
          : removed.refilled(reloadedPage, idOf: (element) => element.id),
    );
  }
}

/// Saves the selection in the backend. The list gets the response as is,
/// like a fresh list fetch; the selection gets it through
/// [ModelKind.keepLoaded], read after the await so changes made meanwhile
/// aren't lost.
class ModelDatabaseUpdate<T extends ProjectContent<T>>
    extends ReduxAction<AppState>
    with Throttle {
  ModelDatabaseUpdate(this.kind);

  final ModelKind<T> kind;

  @override
  Future<AppState?> reduce() async {
    final T? staged = kind.selectedOf(state);
    if (staged == null) return null;
    final T selected = kind.inOpenProject(staged, state);
    final T response = await kind.api().update(selected);
    final T local = kind.selectedOf(state) ?? selected;
    final AppState listed = kind.withList(
      state,
      kind
          .of(state)
          .replacingWhere((element) => element.id == selected.id, response),
    );
    return kind
        .withSelected(listed, kind.keepLoaded(response, local))
        .clearUnsavedChanges(kind.entry);
  }
}

/// Saves new [notes] for [model] straight from the overview, without going
/// through the selection and its unsaved-changes flow. The list entry is
/// replaced with the backend's response. A selection of the same model only
/// gets the new notes: its other fields may hold unsaved edits, and a later
/// save must not send the old notes back.
class ModelNotesUpdateAction<T extends ProjectContent<T>>
    extends ReduxAction<AppState>
    with NonReentrant {
  ModelNotesUpdateAction(this.kind, this.model, this.notes);

  final ModelKind<T> kind;
  final T model;
  final String? notes;

  @override
  Future<AppState?> reduce() async {
    final T response = await kind.api().update(
      kind.inOpenProject(model.withComment(notes), state),
    );
    final T? selected = kind.selectedOf(state);
    final AppState listed = kind.withList(
      state,
      kind
          .of(state)
          .replacingWhere((element) => element.id == response.id, response),
    );
    return selected?.id == response.id
        ? kind.withSelected(listed, selected!.withComment(response.comment))
        : listed;
  }
}

/// Loads the model with [id] from the open project and selects it, as a
/// detail location that names it needs when it isn't selected already. The
/// page's unsaved edits go with the previous selection, as with
/// [SelectModelAction].
///
/// A failed load throws, so whoever dispatched it can tell the person. A
/// load that ends after another project opened, or after another model of
/// this kind was selected meanwhile, is dropped: selecting it then would
/// replace the newer choice and throw away its unsaved edits.
class OpenModelAction<T extends ProjectContent<T>> extends ReduxAction<AppState>
    with NonReentrant {
  OpenModelAction(this.kind, this.id);

  final ModelKind<T> kind;
  final String id;

  @override
  Object? nonReentrantKeyParams() => id;

  @override
  Future<AppState?> reduce() async {
    final String? projectId = state.selectedProject?.id;
    final String? selectedId = kind.selectedOf(state)?.id;
    final T model = await kind.api().getById(id, projectId: projectId);
    if (state.selectedProject?.id != projectId) return null;
    if (kind.selectedOf(state)?.id != selectedId) return null;
    return kind
        .resetSelectionState(kind.withSelected(state, model))
        .clearUnsavedChanges(kind.entry);
  }
}
