import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/base/dialog/form_dialog.dart';
import 'package:stelaris/feature/base/dialog/notice_box.dart';
import 'package:stelaris/util/constants.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/typedefs.dart';

/// Asks to confirm deleting [value], deletes it with [successfully] and
/// closes once that went through; a failed delete leaves the dialog open.
class DeleteDialog<E> extends StatefulWidget {
  const DeleteDialog({
    required this.title,
    required this.header,
    required this.value,
    required this.successfully,
    super.key,
  });

  final String title;
  final List<TextSpan> header;
  final E value;
  final MapToDeleteSuccessfully<E> successfully;

  @override
  State<DeleteDialog<E>> createState() => _DeleteDialogState<E>();
}

class _DeleteDialogState<E> extends State<DeleteDialog<E>> {
  /// Whether the delete runs, which keeps the dialog open meanwhile.
  bool _deleting = false;

  Future<void> _delete() async {
    if (_deleting) return;
    setState(() => _deleting = true);
    final deleted = await widget.successfully(widget.value);
    if (!mounted) return;
    if (deleted) {
      Navigator.of(context).pop(true);
    } else {
      setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FormDialog(
      title: widget.title,
      actionIcon: Icons.delete_outline,
      actionLabel: context.l10n.tooltip_delete,
      destructive: true,
      maxWidth: 420,
      busy: _deleting,
      onSubmit: _deleting ? null : _delete,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(TextSpan(children: widget.header)),
          verticalSpacing10,
          NoticeBox(
            icon: Icons.warning_amber_rounded,
            color: theme.colorScheme.error,
            content: Text(
              context.l10n.delete_dialog_irreversible,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
