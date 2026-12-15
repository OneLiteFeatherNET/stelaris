import 'package:stelaris/feature/auth/session_indicator.dart';
import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/project/project_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/project/project_vm_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/util/constants.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';

import 'dialog/project_create_dialog.dart';
import 'dialog/project_edit_dialog.dart';
import 'parts/backend_unavailable_view.dart';
import 'parts/project_pack_icon.dart';
import 'parts/project_selection_card.dart';

class ProjectSelectionPage extends StatefulWidget {
  const ProjectSelectionPage({
    this.loadPackIcon = loadProjectPackIcon,
    super.key,
  });

  /// Loads the pack icon shown in front of a project, injectable for tests.
  final ProjectPackIconLoader loadPackIcon;

  @override
  State<ProjectSelectionPage> createState() => _ProjectSelectionPageState();
}

class _ProjectSelectionPageState extends State<ProjectSelectionPage> {
  Project? _selected;

  /// Whether the projects are loaded again after they failed. Keeps the
  /// unavailable view up meanwhile instead of flashing the selection.
  bool _retrying = false;

  /// Whether the projects are loaded again on request while they are shown.
  bool _refreshing = false;

  /// The pack icon of each project by its id, loaded once while the page is
  /// open and again after the project was edited.
  final Map<String, Future<ProjectPackIcon?>> _packIcons = {};

  Future<ProjectPackIcon?>? _packIconOf(Project project) {
    final id = project.id;
    if (id == null) return null;
    return _packIcons.putIfAbsent(id, () => widget.loadPackIcon(project));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      // This page sits outside the shell that carries the app bar, and it is
      // the first thing anyone sees after signing in - and where they stay if
      // they have no project. Without this there is no way to sign out of it.
      // Renders nothing where no identity provider is configured, so an
      // unauthenticated deployment looks exactly as it did.
      body: Stack(
        children: [
          const Positioned(
            top: 8,
            right: 8,
            child: SafeArea(child: SessionIndicator()),
          ),
          StoreConnector<AppState, ProjectViewModel>(
        onInit: (store) => _loadProjects(store.dispatchAndWait),
        vm: () => ProjectVmFactory(localSelection: _selected),
        builder: (context, vm) {
          if (vm.isUnavailable || _retrying) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: BackendUnavailableView(
                  isRetrying: _retrying,
                  onRetry: _retry,
                ),
              ),
            );
          }
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App Branding
                  Image.asset(
                    'assets/logo_stelaris_v1.webp',
                    width: 80,
                    height: 80,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.auto_awesome,
                      size: 64,
                      color: colorScheme.primary,
                    ),
                  ),
                  heightTen,
                  Text(
                    context.l10n.welcome_to_stelaris,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  verticalSpacing25,
                  ProjectSelectionCard(
                    projects: vm.projects,
                    selected: vm.selected,
                    isLoading: vm.isLoading,
                    onSelectProject: (project) =>
                        setState(() => _selected = project),
                    onEditProject: (project) =>
                        _openEditDialog(context, project),
                    onCreateProject: () => _openCreateDialog(context),
                    onProceed: () => _proceedWithProject(vm, vm.selected!),
                    onRefresh: _refresh,
                    isRefreshing: _refreshing,
                    packIconOf: _packIconOf,
                  ),
                ],
              ),
            ),
          );
            },
          ),
        ],
      ),
    );
  }

  /// Loads the projects. A failure is not thrown on: the store remembers
  /// it, and the page shows the unavailable view for it.
  Future<void> _loadProjects(
    Future<ActionStatus> Function(ReduxAction<AppState> action) dispatch,
  ) async {
    try {
      await dispatch(InitProjectAction());
    } catch (_) {}
  }

  Future<void> _retry() async {
    setState(() => _retrying = true);
    await _loadProjects((action) => context.dispatchAndWait(action));
    if (!mounted) return;
    setState(() => _retrying = false);
  }

  /// Loads the projects again, for example after someone else created one.
  /// The pack icons load again as well, they may have changed meanwhile.
  Future<void> _refresh() async {
    setState(() {
      _refreshing = true;
      _packIcons.clear();
    });
    await _loadProjects((action) => context.dispatchAndWait(action));
    if (!mounted) return;
    setState(() => _refreshing = false);
  }

  /// Opens the create dialog. A created project is selected, and a snackbar
  /// offers to set up its pack right away.
  Future<void> _openCreateDialog(BuildContext context) async {
    final created = await _openProjectDialog(
      context,
      (context) => const CreateProjectDialog(),
    );
    if (created == null || !mounted) return;
    this.context.showSuccessSnackBar(
      this.context.l10n.project_created(created.displayName),
      duration: const Duration(seconds: 6),
      action: SnackBarAction(
        label: this.context.l10n.project_created_set_up_pack,
        onPressed: () {
          if (!mounted) return;
          _openEditDialog(this.context, created, tab: EditProjectTab.pack);
        },
      ),
    );
  }

  void _openEditDialog(
    BuildContext context,
    Project project, {
    EditProjectTab tab = EditProjectTab.project,
  }) {
    _openProjectDialog(
      context,
      (context) => EditProjectDialog(project: project, initialTab: tab),
    ).whenComplete(() {
      // The dialog may have changed the pack icon.
      if (!mounted) return;
      setState(() {
        _packIcons.remove(project.id);
      });
    });
  }

  Future<Project?> _openProjectDialog(
    BuildContext context,
    WidgetBuilder builder,
  ) async {
    final result = await showDialog<Project>(
      context: context,
      builder: builder,
    );
    if (result != null && mounted) {
      setState(() => _selected = result);
    }
    return result;
  }

  void _proceedWithProject(ProjectViewModel vm, Project selected) {
    // An offer to set up the pack only works on this page.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    vm.onSelectProject(selected);
    context.goToPage(NavigationEntry.attributes.route);
  }
}
