import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/sound/sound_file_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/asset/loading/asset_library.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/sound/modal/sound_file_modal.dart';
import 'package:stelaris/feature/sound/picker/sound_picker.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_queue.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';

/// What the sound picker needs besides the store, in tests: where the
/// sounds come from and how new ones are stored.
class SoundPickerDeps {
  const SoundPickerDeps({
    this.library,
    this.upload,
    this.pickFiles,
  });

  final AssetLibrary? library;
  final AssetFileUpload? upload;
  final Future<List<PendingAssetFile>> Function()? pickFiles;
}

/// Shows the dialog that edits [source], a file of the selected sound event.
/// Its uploaded sound is chosen in the [SoundPicker], in place of the form.
Future<void> showSoundFileModal({
  required BuildContext context,
  required SoundFileSource source,
  required SoundPickerDeps deps,
}) {
  final state = StoreProvider.state<AppState>(context, notify: false);
  final project = state.selectedProject;
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => SoundFileModal(
      initialData: source,
      create: false,
      pickSound: project?.id == null
          ? null
          : (context, selectedKey, onPicked, onBack) => _picker(
              deps,
              project: project!,
              eventKey: state.selectedSoundEvent?.key,
              selectedKey: selectedKey,
              onPicked: onPicked,
              onCancel: onBack,
              embedded: true,
            ),
      onSave: (soundFile) =>
          dialogContext.dispatch(SoundFileUpdateAction(soundFile)),
    ),
  );
}

/// Shows the dialog that adds files to the selected sound event: uploaded
/// sounds chosen in the [SoundPicker], several at once, or one file added
/// by hand, e.g. a vanilla sound. [files] are uploaded on opening.
Future<void> showAddSoundsDialog({
  required BuildContext context,
  required SoundPickerDeps deps,
  List<PendingAssetFile> files = const [],
}) async {
  final state = StoreProvider.state<AppState>(context, notify: false);
  final project = state.selectedProject;
  final event = state.selectedSoundEvent;
  final eventId = event?.id;
  if (project?.id == null || eventId == null) return;
  final added = await showDialog<List<AssetModel>>(
    context: context,
    builder: (dialogContext) => _AddSoundsDialog(
      picker: (onManual) => _picker(
        deps,
        project: project!,
        eventKey: event!.key,
        inEventIds: {for (final file in event.files.items) ?file.assetId},
        initialFiles: files,
        onAdd: (sounds) => Navigator.of(dialogContext).pop(sounds),
        onCancel: () => Navigator.of(dialogContext).pop(),
        onManual: onManual,
      ),
      onSaveManual: (soundFile) => dialogContext.dispatch(
        SoundFileLinkAction(soundFile, eventId: eventId),
      ),
    ),
  );
  if (added == null || !context.mounted) return;
  await _link(context, eventId, added);
}

/// Links [sounds] to the sound event [eventId] with [defaultSoundValues],
/// one after the other, and says how many failed.
Future<void> _link(
  BuildContext context,
  String eventId,
  List<AssetModel> sounds,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = context.l10n;
  var failed = 0;
  for (final sound in sounds) {
    if (!context.mounted) return;
    final (:ok, :error) = await context.dispatchAndCatch(
      SoundFileLinkAction(
        defaultSoundValues.copyWith(
          // The backend links a file only under the key of its sound.
          name: sound.key,
          type: 'file',
          assetId: sound.id,
        ),
        eventId: eventId,
      ),
    );
    if (error != null) failed++;
  }
  if (failed > 0) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.sound_picker_link_failed(failed))),
    );
  }
}

SoundPicker _picker(
  SoundPickerDeps deps, {
  required Project project,
  required String? eventKey,
  required VoidCallback onCancel,
  String? selectedKey,
  Set<String> inEventIds = const {},
  List<PendingAssetFile> initialFiles = const [],
  SoundsAdded? onAdd,
  ValueChanged<AssetModel>? onPicked,
  VoidCallback? onManual,
  bool embedded = false,
}) {
  return SoundPicker(
    projectId: project.id!,
    namespace: project.key,
    library: deps.library,
    upload: deps.upload,
    pickFiles: deps.pickFiles,
    keyFolder: soundKeyFolder(eventKey),
    selectedKey: selectedKey,
    inEventIds: inEventIds,
    initialFiles: initialFiles,
    onAdd: onAdd,
    onPicked: onPicked,
    onManual: onManual,
    onCancel: onCancel,
    embedded: embedded,
  );
}

/// The steps of adding files: the picker, or the form that adds one file
/// by hand in its place, with a way back.
class _AddSoundsDialog extends StatefulWidget {
  const _AddSoundsDialog({required this.picker, required this.onSaveManual});

  /// Builds the picker; its manual button leads to the form.
  final Widget Function(VoidCallback onManual) picker;
  final ValueChanged<SoundFileSource> onSaveManual;

  @override
  State<_AddSoundsDialog> createState() => _AddSoundsDialogState();
}

class _AddSoundsDialogState extends State<_AddSoundsDialog> {
  bool _manual = false;

  @override
  Widget build(BuildContext context) {
    if (!_manual) {
      return widget.picker(() => setState(() => _manual = true));
    }
    return SoundFileModal(
      create: true,
      onBack: () => setState(() => _manual = false),
      onSave: widget.onSaveManual,
    );
  }
}

/// The folder a sound uploaded for the event [eventKey] is suggested under:
/// the first part of the key, as Minecraft sorts its sounds, e.g. `ui` for
/// `ui.button.click`, or `sound` without one.
String soundKeyFolder(String? eventKey) {
  final path = eventKey?.split(':').last ?? '';
  final first = path.split('.').first.toLowerCase();
  return RegExp(r'^[a-z0-9_-]+$').hasMatch(first) ? first : 'sound';
}
