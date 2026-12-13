import 'package:material_ui/material_ui.dart';

/// The delete icon of a page header, in the error color of the theme. It is
/// there once, beside save, and stands out from it. Cards and rows repeat
/// their delete button, so theirs stays neutral, see [DeleteIconButton].
class DeleteIcon extends StatelessWidget {
  const DeleteIcon({super.key});

  @override
  Widget build(BuildContext context) =>
      Icon(Icons.delete_forever, color: Theme.of(context).colorScheme.error);
}

/// The delete button of a card, neutral like the other actions beside it:
/// the dialog it opens is where the red is. What it deletes and how it asks
/// first is up to [onPressed].
class DeleteIconButton extends StatelessWidget {
  const DeleteIconButton({required this.onPressed, this.tooltip, super.key});

  final VoidCallback? onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    icon: const Icon(Icons.delete_forever),
    onPressed: onPressed,
  );
}
