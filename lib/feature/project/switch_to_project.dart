import 'package:async_redux/async_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/project/project_actions.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/base/unsaved/unsaved_changes_guard.dart';
import 'package:stelaris/feature/project/dialog/switch_project_dialog.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Switches to [target], asking first when a project ([current]) is open,
/// since switching drops the loaded lists, and then what to do with
/// unsaved edits on an open detail page, which it drops too.
///
/// Every project switch goes through here, so none of them loses edits
/// without asking.
Future<void> switchToProject(
  BuildContext context,
  Project? current,
  Project target,
) async {
  if (current != null) {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (_) =>
          SwitchProjectDialog(currentProject: current, targetProject: target),
    );
    if (confirmed != true || !context.mounted) return;
  }
  if (!await confirmLeaveIfDirty(context) || !context.mounted) return;
  _selectAndMoveAlong(context, target);
}

/// Selects [target] and, on a page of a project, moves on to the same page of
/// [target]: the location names the project, and a page left on the old one
/// would select that again. A detail page goes to its list, since its model
/// belongs to the old project.
///
/// The selection drops unsaved edits before the route changes, so a detail
/// page's exit guard does not ask about them a second time.
void _selectAndMoveAlong(BuildContext context, Project target) {
  final GoRouter? router = GoRouter.maybeOf(context);
  final String? location = router?.state.matchedLocation;
  context.dispatch(SelectProjectAction(target));
  if (router == null || location == null || projectIdOf(location) == null) {
    return;
  }
  final SidebarDestination? page = destinationForLocation(
    sidebarPages,
    pagePath(location),
  );
  router.go(
    projectLocation(page?.route ?? NavigationEntry.attributes.route, target.id),
  );
}
