import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_card.dart';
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
    return AssetPickerCard(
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
