import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/base/empty_data_widget.dart';
import 'package:stelaris/util/l10n_ext.dart';

/// Says in place of [child], the empty list, that [loadAction] failed and
/// why, with [onRetry] to load again
///
/// Shown only while nothing is loaded: a list that is shown stays, its
/// failed loads go to a snack bar, see `dispatchListLoad`.
///
/// Only this widget listens to the store for the failure. Asking the store
/// through the context instead would rebuild the whole list on every
/// dispatch, and keep doing so after the list has loaded
class ListLoadFailure extends StatelessWidget {
  const ListLoadFailure({
    required this.loadAction,
    required this.child,
    this.onRetry,
    super.key,
  });

  /// The type of the action that failed, which holds the reason.
  final Type loadAction;
  final VoidCallback? onRetry;

  /// What is shown while [loadAction] didn't fail
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, ({bool failed, String? reason})>(
      converter: (store) {
        // A failure leaves the state as it was, and a connector only looks
        // again when the state or the actions in progress changed. Asking
        // isWaiting has the store report the load starting and ending
        store.isWaiting(loadAction);
        return (
          failed: store.isFailed(loadAction),
          reason: store.exceptionFor(loadAction)?.message,
        );
      },
      builder: (context, vm) =>
          vm.failed ? _failure(context, vm.reason) : child,
    );
  }

  Widget _failure(BuildContext context, String? reason) {
    final l10n = context.l10n;
    final onRetry = this.onRetry;
    return EmptyDataWidget.full(
      key: const Key('list_load_failure'),
      header: l10n.model_page_load_failed,
      subHeader: reason ?? l10n.model_page_load_failed_hint,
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
