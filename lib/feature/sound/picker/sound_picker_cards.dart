import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_form.dart';
import 'package:stelaris/feature/sound/upload/sound_upload_queue.dart';
import 'package:stelaris/util/app_shapes.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// The height of a card in the grid of the sound picker: the name and the
/// key, or an upload with its progress.
const double soundPickerCardHeight = 80;

/// An uploaded sound in the grid of the sound picker: its name and its key.
/// A tap selects it, shown by the check in the corner.
class SoundAssetCard extends StatelessWidget {
  const SoundAssetCard({
    required this.sound,
    required this.selected,
    required this.multiple,
    required this.onTap,
    this.inEvent = false,
    super.key,
  });

  final AssetModel sound;
  final bool selected;

  /// Whether several sounds can be selected, shown with check boxes then.
  final bool multiple;
  final VoidCallback onTap;

  /// Whether a file of the sound event already plays the sound.
  final bool inEvent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final mutedSmall = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );
    return _PickerCard(
      selected: selected,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                switch ((multiple, selected)) {
                  (true, true) => Icons.check_box,
                  (true, false) => Icons.check_box_outline_blank,
                  (false, true) => Icons.radio_button_checked,
                  (false, false) => Icons.radio_button_unchecked,
                },
                size: 20,
                color: selected
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  sound.displayName,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Expanded(
                child: Text(
                  sound.key,
                  style: mutedSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (inEvent)
                Text(
                  l10n.sound_picker_in_event,
                  key: const Key('sound_picker_in_event'),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A file being uploaded in the grid of the sound picker, where its sound
/// appears once it is stored: its name and how far it got, or why it failed
/// with a way to try again or drop it.
class SoundUploadCard extends StatelessWidget {
  const SoundUploadCard({
    required this.upload,
    required this.onRetry,
    required this.onDismiss,
    super.key,
  });

  final SoundUpload upload;
  final VoidCallback onRetry;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: upload,
    builder: (context, _) => _build(context),
  );

  Widget _build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final failed = upload.stage == SoundUploadStage.failed;
    return _PickerCard(
      selected: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                failed ? Icons.error_outline : Icons.upload,
                size: 20,
                color: failed ? colorScheme.error : colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  upload.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (failed && upload.retryable)
                _SmallIconButton(
                  key: const Key('sound_upload_retry'),
                  tooltip: l10n.asset_picker_retry,
                  onPressed: onRetry,
                  icon: Icons.refresh,
                ),
              if (failed)
                _SmallIconButton(
                  key: const Key('sound_upload_dismiss'),
                  tooltip: l10n.sound_upload_dismiss,
                  onPressed: onDismiss,
                  icon: Icons.close,
                ),
            ],
          ),
          const Spacer(),
          if (failed) _failure(context) else _progress(context),
        ],
      ),
    );
  }

  Widget _progress(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          upload.stage == SoundUploadStage.waiting
              ? l10n.sound_upload_waiting
              : l10n.sound_upload_uploading,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: upload.stage == SoundUploadStage.waiting ? 0 : upload.progress,
        ),
      ],
    );
  }

  Widget _failure(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final reason = switch (upload.problem) {
      SoundUploadProblem.unsupported => l10n.asset_upload_unsupported_sound,
      SoundUploadProblem.tooLarge => l10n.asset_upload_too_large(
        upload.name,
        formatFileSize(upload.size ?? 0),
        formatFileSize(maxAssetFileBytes),
      ),
      SoundUploadProblem.readFailed => l10n.asset_upload_read_failed,
      SoundUploadProblem.keyTaken => l10n.sound_upload_key_taken(
        upload.keyPath,
      ),
      SoundUploadProblem.uploadFailed ||
      null => upload.message ?? l10n.sound_upload_failed,
    };
    return Text(
      reason,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.error,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// A small icon button in the title row of an upload card, as tall as the
/// name in every density.
class _SmallIconButton extends StatelessWidget {
  const _SmallIconButton({
    required this.tooltip,
    required this.onPressed,
    required this.icon,
    super.key,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onPressed,
    iconSize: 18,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints.tightFor(width: 24, height: 24),
    style: const ButtonStyle(
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
    icon: Icon(icon),
  );
}

/// The frame of a card in the sound picker, like a compact texture card:
/// outlined in the primary color while [selected].
class _PickerCard extends StatelessWidget {
  const _PickerCard({required this.selected, required this.child, this.onTap});

  final bool selected;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final card = Card.filled(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: colorScheme.surfaceContainerLow,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: child,
        ),
      ),
    );
    // Screen readers hear the selection the frame shows.
    return Semantics(
      selected: selected,
      child: !selected
          ? card
          : DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                border: Border.all(color: colorScheme.primary, width: 2),
                borderRadius: BorderRadius.circular(AppShapes.medium),
              ),
              child: card,
            ),
    );
  }
}
