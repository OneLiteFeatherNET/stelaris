import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// Action to set or clear the currently selected project for the session.
class SelectProjectAction extends ReduxAction<AppState> {
  final Project? project;

  SelectProjectAction(this.project);

  @override
  AppState reduce() {
    // The lists and selections of every kind belong to the project that
    // was open.
    final AppState opened = state.copyWith(
      selectedProject: project,
      expressionCatalog: null,
      expressionCatalogProjectId: null,
      unsavedChanges: null,
    );
    return allModelKinds.fold(opened, (state, kind) => kind.cleared(state));
  }
}

/// Selects the project with [projectId], as a route below that project needs
/// before it can show anything of it.
///
/// Does nothing when it is selected already, takes it from the known
/// projects when it is there, and only fetches it otherwise.
///
/// A fetch can end after something else selected a project meanwhile -
/// this one, as a route below it can ask for it twice at once, or another
/// one the person chose while waiting. Selecting it then would drop what
/// was opened meanwhile or override the newer choice, so the fetch is
/// dropped when the selection changed while it ran.
class EnsureProjectSelectedAction extends ReduxAction<AppState> {
  final String projectId;

  EnsureProjectSelectedAction(this.projectId);

  bool get _isSelected => state.selectedProject?.id == projectId;

  @override
  Future<AppState?> reduce() async {
    if (_isSelected) return null;
    final String? selectedId = state.selectedProject?.id;
    final Project project =
        state.projects.where((p) => p.id == projectId).firstOrNull ??
        await ApiService().projectApi.getById(projectId);
    if (state.selectedProject?.id != selectedId) return null;
    dispatch(SelectProjectAction(project));
    return null;
  }
}

/// Action to fetch projects from the backend API.
class InitProjectAction extends ReduxAction<AppState> {
  final int page;
  final int size;

  InitProjectAction({this.page = 1, this.size = 50});

  @override
  Future<AppState?> reduce() async {
    final paginatedResult = await ApiService().projectApi.getPage(
      page: page,
      size: size,
    );
    final fetchedProjects = paginatedResult.items;

    Project? updatedSelected = state.selectedProject;
    if (updatedSelected != null) {
      final matchIndex = fetchedProjects.indexWhere(
        (p) => p.id == updatedSelected!.id || p.key == updatedSelected.key,
      );
      if (matchIndex != -1) {
        updatedSelected = fetchedProjects[matchIndex];
      }
    }

    return state.copyWith(
      projects: fetchedProjects,
      selectedProject: updatedSelected,
    );
  }
}

/// Action to add a new project via the backend API and update state.
/// Optionally selects the newly created project immediately.
class AddProjectAction extends ReduxAction<AppState> with NonReentrant {
  final Project project;
  final bool select;

  AddProjectAction(this.project, {this.select = true});

  @override
  Future<AppState?> reduce() async {
    final created = await ApiService().projectApi.add(project);
    final updatedProjects = List<Project>.of(state.projects)..add(created);
    return state.copyWith(
      projects: updatedProjects,
      selectedProject: select ? created : state.selectedProject,
    );
  }
}

/// Action to update an existing project via the backend API and update state.
class UpdateProjectAction extends ReduxAction<AppState> with NonReentrant {
  final Project project;

  UpdateProjectAction(this.project);

  @override
  Future<AppState?> reduce() async {
    final updated = await ApiService().projectApi.update(project);
    final updatedProjects = List<Project>.of(state.projects);
    final index = updatedProjects.indexWhere(
      (p) => p.id == updated.id || p.key == updated.key,
    );
    if (index != -1) {
      updatedProjects[index] = updated;
    } else {
      updatedProjects.add(updated);
    }
    final updatedSelected =
        (state.selectedProject?.id == updated.id ||
            state.selectedProject?.key == updated.key)
        ? updated
        : state.selectedProject;
    return state.copyWith(
      projects: updatedProjects,
      selectedProject: updatedSelected,
    );
  }
}

/// Action to remove a project from the backend API and state.
/// Sets the pack icon of the project [projectId] to [iconAssetId] once its
/// pack meta is stored. The project itself was saved before and answered the
/// icon it had then.
class SetProjectPackIconAction extends ReduxAction<AppState> {
  final String projectId;
  final String? iconAssetId;

  SetProjectPackIconAction(this.projectId, this.iconAssetId);

  @override
  AppState reduce() {
    Project update(Project project) => project.id == projectId
        ? project.copyWith(packIconAssetId: iconAssetId)
        : project;
    final selected = state.selectedProject;
    return state.copyWith(
      projects: state.projects.map(update).toList(),
      selectedProject: selected == null ? null : update(selected),
    );
  }
}

class RemoveProjectAction extends ReduxAction<AppState> with NonReentrant {
  final Project project;

  RemoveProjectAction(this.project);

  @override
  Future<AppState?> reduce() async {
    await ApiService().projectApi.remove(project);
    final updatedProjects = List<Project>.of(state.projects)
      ..removeWhere((p) => p.id == project.id || p.key == project.key);
    final updatedSelected =
        (state.selectedProject?.id == project.id ||
            state.selectedProject?.key == project.key)
        ? null
        : state.selectedProject;
    return state.copyWith(
      projects: updatedProjects,
      selectedProject: updatedSelected,
    );
  }
}
