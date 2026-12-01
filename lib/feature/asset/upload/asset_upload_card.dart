import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_form.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_queue.dart';
import 'package:stelaris/util/app_shapes.dart';
import 'package:stelaris/util/l10n_ext.dart';

/// A file being uploaded in the grid of an asset picker, where its asset
/// appears once it is stored: its name and how far it got, or why it failed
/// with a way to try again or drop it.
class AssetUploadCard extends StatelessWidget {
  const AssetUploadCard({
    required this.upload,
    required this.onRetry,
    required this.onDismiss,
    required this.unsupportedMessage,
    this.compact = false,
    super.key,
  });

  final AssetUpload upload;

  /// Whether the card is as low as a compact texture card: only the bar
  /// shows the progress, and a failure gets one line, its tooltip the rest.
  final bool compact;

  /// Why a file of another type is not uploaded, e.g. only `.ogg` is.
  final String unsupportedMessage;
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
    final failed = upload.stage == AssetUploadStage.failed;
    return AssetPickerCard(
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
                  key: const Key('asset_upload_retry'),
                  tooltip: l10n.asset_picker_retry,
                  onPressed: onRetry,
                  icon: Icons.refresh,
                ),
              if (failed)
                _SmallIconButton(
                  key: const Key('asset_upload_dismiss'),
                  tooltip: l10n.asset_upload_dismiss,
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
    final stage = upload.stage == AssetUploadStage.waiting
        ? l10n.asset_upload_waiting
        : l10n.asset_upload_uploading;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!compact) ...[
          Text(
            stage,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
        ],
        LinearProgressIndicator(
          semanticsLabel: stage,
          value: upload.stage == AssetUploadStage.waiting ? 0 : upload.progress,
        ),
      ],
    );
  }

  Widget _failure(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final reason = switch (upload.problem) {
      AssetUploadProblem.unsupported => unsupportedMessage,
      AssetUploadProblem.tooLarge => l10n.asset_upload_too_large(
        upload.name,
        formatFileSize(upload.size ?? 0),
        formatFileSize(maxAssetFileBytes),
      ),
      AssetUploadProblem.readFailed => l10n.asset_upload_read_failed,
      AssetUploadProblem.keyTaken => l10n.asset_upload_key_taken(
        upload.keyPath,
      ),
      AssetUploadProblem.uploadFailed ||
      null => upload.message ?? l10n.asset_upload_failed,
    };
    final text = Text(
      reason,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.error,
      ),
      maxLines: compact ? 1 : 2,
      overflow: TextOverflow.ellipsis,
    );
    return compact ? Tooltip(message: reason, child: text) : text;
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
    style: const ButtonStyle(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
    icon: Icon(icon),
  );
}

/// The frame of a card in an asset picker, like a compact texture card:
/// outlined in the primary color while [selected].
class AssetPickerCard extends StatelessWidget {
  const AssetPickerCard({
    required this.selected,
    required this.child,
    this.onTap,
    super.key,
  });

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
