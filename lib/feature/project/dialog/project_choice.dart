import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/project/project_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/base/edit_card/edit_field.dart';
import 'package:stelaris/feature/project/badge/project_labor_badge.dart';
import 'package:stelaris/feature/project/switch_to_project.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// The choice of the active project among [projects], starting at [current].
/// Picking another project asks for confirmation before switching to it.
ChoiceEdit<Project> projectChoice(
  BuildContext context, {
  required List<Project> projects,
  required Project current,
}) {
  return ChoiceEdit<Project>(
    label: context.l10n.project_choice_title,
    icon: Icons.folder_outlined,
    value: current,
    options: projects,
    display: (project) => '${project.displayName} (${project.key})',
    optionTrailing: (project) =>
        project.labor ? const ProjectLaborBadge(fontSize: 10) : null,
    onChanged: (project) => switchToProject(context, current, project),
    refresh: () async {
      final (:ok, :error) = await context.dispatchAndCatch(
        InitProjectAction(),
      );
      if (!ok) throw error!;
      if (!context.mounted) return projects;
      return StoreProvider.state<AppState>(context, notify: false).projects;
    },
  );
}
