import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/project/project_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/base/dialog/form_dialog.dart';
import 'package:stelaris/util/constants.dart';
import 'package:stelaris/util/formatter/formatters.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/validators.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/feature/base/input/length_counter.dart';

/// Creates a [Project] and selects it. Pops the project as the backend
/// stored it, with its id.
class CreateProjectDialog extends StatefulWidget {
  const CreateProjectDialog({super.key});

  @override
  State<CreateProjectDialog> createState() => _CreateProjectDialogState();
}

class _CreateProjectDialogState extends State<CreateProjectDialog> {
  final _formKey = GlobalKey<FormState>();
  final _displayNameController = TextEditingController();
  final _keyController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _projectUrlController = TextEditingController();
  final _docuUrlController = TextEditingController();
  bool _labor = false;

  @override
  void dispose() {
    _displayNameController.dispose();
    _keyController.dispose();
    _descriptionController.dispose();
    _projectUrlController.dispose();
    _docuUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormDialog(
      title: context.l10n.dialog_project_create_title,
      actionIcon: Icons.add,
      actionLabel: context.l10n.dialog_project_create_button,
      onSubmit: _handleCreate,
      maxWidth: 550,
      maxHeight: 700,
      content: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _displayNameController,
              maxLength: maxTextLength,
              buildCounter: nearLimitCounter,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                labelText: '${context.l10n.dialog_project_display_name} *',
                hintText: context.l10n.dialog_project_display_name_hint,
                prefixIcon: const Icon(Icons.title),
              ),
              validator: Validators.required(
                context.l10n.validation_display_name_required,
              ),
            ),
            verticalSpacing10,
            TextFormField(
              controller: _keyController,
              maxLength: maxTextLength,
              buildCounter: nearLimitCounter,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              inputFormatters: const [lowerCaseFormatter],
              decoration: InputDecoration(
                labelText: '${context.l10n.dialog_project_key} *',
                hintText: context.l10n.dialog_project_key_hint,
                prefixIcon: const Icon(Icons.vpn_key_outlined),
              ),
              validator: Validators.adventureNamespace(context.l10n),
            ),
            verticalSpacing10,
            TextFormField(
              controller: _descriptionController,
              maxLength: maxTextLength,
              buildCounter: nearLimitCounter,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: context.l10n.dialog_project_description,
                hintText: context.l10n.project_description_hint,
                alignLabelWithHint: true,
              ),
            ),
            verticalSpacing10,
            TextFormField(
              controller: _projectUrlController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: Validators.maxLength(context.l10n, maxTextLength),
              decoration: InputDecoration(
                labelText: context.l10n.dialog_project_url,
                hintText: 'https://github.com/...',
                prefixIcon: const Icon(Icons.link),
              ),
            ),
            verticalSpacing10,
            TextFormField(
              controller: _docuUrlController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: Validators.maxLength(context.l10n, maxTextLength),
              decoration: InputDecoration(
                labelText: context.l10n.dialog_project_docu_url,
                hintText: 'https://docs.example.com/...',
                prefixIcon: const Icon(Icons.menu_book_outlined),
              ),
            ),
            verticalSpacing10,
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.l10n.dialog_project_labor),
              subtitle: Text(
                context.l10n.project_labor_toggle,
                style: const TextStyle(fontSize: 12),
              ),
              value: _labor,
              onChanged: (val) {
                setState(() {
                  _labor = val;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleCreate() async {
    if (!_formKey.currentState!.validate()) return;

    final key = _keyController.text.trim();
    final displayName = _displayNameController.text.trim();
    final desc = _descriptionController.text.trim();
    final projectUrl = _projectUrlController.text.trim();
    final docuUrl = _docuUrlController.text.trim();

    final newProject = Project(
      displayName: displayName,
      key: key,
      description: desc.isEmpty ? null : desc,
      projectUrl: projectUrl.isEmpty ? null : projectUrl,
      docuUrl: docuUrl.isEmpty ? null : docuUrl,
      labor: _labor,
    );

    final (:ok, :error) = await context.dispatchAndCatch(
      AddProjectAction(newProject, select: true),
    );
    if (!mounted) return;
    if (error != null) {
      context.showErrorSnackBar(error);
      return;
    }
    if (!ok) return;
    // The action selected the project the backend returned.
    final created = StoreProvider.state<AppState>(
      context,
      notify: false,
    ).selectedProject;
    Navigator.of(context).pop(created);
  }
}
