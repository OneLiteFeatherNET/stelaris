import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/base/empty_data_widget.dart';
import 'package:stelaris/util/l10n_ext.dart';

/// Says in place of an empty list that [loadAction] failed and why, with
/// [onRetry] to load again.
///
/// Shown only while nothing is loaded: a list that is shown stays, its
/// failed loads go to a snack bar, see `dispatchListLoad`.
class ListLoadFailure extends StatelessWidget {
  const ListLoadFailure({
    required this.loadAction,
    this.onRetry,
    super.key = const Key('list_load_failure'),
  });

  /// The type of the action that failed, which holds the reason.
  final Type loadAction;
  final VoidCallback? onRetry;

  /// Whether [loadAction] failed, so this is to be shown instead of an empty
  /// list.
  static bool failed(BuildContext context, Type loadAction) =>
      context.isFailed(loadAction);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onRetry = this.onRetry;
    return EmptyDataWidget.full(
      header: l10n.model_page_load_failed,
      subHeader:
          context.exceptionFor(loadAction)?.message ??
          l10n.model_page_load_failed_hint,
      icon: Icons.cloud_off_outlined,
      action: onRetry == null
          ? null
          : FilledButton.tonal(
              onPressed: onRetry,
              child: Text(l10n.model_page_load_retry),
            ),
    );
  }
}
