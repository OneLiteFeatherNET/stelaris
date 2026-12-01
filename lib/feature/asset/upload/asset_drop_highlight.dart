import 'package:material_ui/material_ui.dart';
import 'package:stelaris/util/app_shapes.dart';

/// How long the highlight takes to fade in and out.
const Duration _fade = Duration(milliseconds: 150);

/// Tints [child] lightly and says with [label] what a drop does while files
/// are dragged over the page; in the error colors with [rejectedLabel] when
/// the dragged files can't be taken.
class AssetDropHighlight extends StatelessWidget {
  const AssetDropHighlight({
    required this.dragging,
    required this.label,
    required this.child,
    this.rejected = false,
    this.rejectedLabel,
    this.gap = 0,
    super.key,
  });

  /// The space between the frame and [child], so the outline of a selected
  /// card at the edge doesn't run into the frame.
  final double gap;

  final bool dragging;

  /// Whether every dragged file is of a type that can't be taken.
  final bool rejected;

  /// What a drop does, e.g. upload the files.
  final String label;

  /// Why the dragged files can't be taken, [label] when null.
  final String? rejectedLabel;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = rejected ? colorScheme.error : colorScheme.primary;
    final chipColor = rejected
        ? colorScheme.errorContainer
        : colorScheme.primaryContainer;
    final onChip = rejected
        ? colorScheme.onErrorContainer
        : colorScheme.onPrimaryContainer;
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(padding: EdgeInsets.all(gap), child: child),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: dragging ? 1 : 0,
              duration: _fade,
              curve: Curves.easeOut,
              // Built while hidden too, so it fades out as well as in.
              child: AnimatedContainer(
                key: const Key('asset_drop_highlight'),
                duration: _fade,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.08),
                  border: Border.all(color: accent, width: 1.5),
                  borderRadius: BorderRadius.circular(AppShapes.medium),
                ),
                alignment: Alignment.bottomCenter,
                padding: const EdgeInsets.all(12),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: chipColor,
                    borderRadius: BorderRadius.circular(AppShapes.full),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          rejected ? Icons.block : Icons.upload_file,
                          size: 18,
                          color: onChip,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          rejected ? rejectedLabel ?? label : label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: onChip,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
