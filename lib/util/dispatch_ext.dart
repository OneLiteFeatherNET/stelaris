import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/util/l10n_ext.dart';

/// What became of a dispatched action: whether it went through, and the
/// error if it failed. An action can also neither go through nor fail, e.g.
/// when a throttle drops it.
typedef DispatchOutcome = ({bool ok, Object? error});

extension DispatchAndCatch on BuildContext {
  /// Dispatches [action] and waits for it, with any error in the outcome.
  ///
  /// The store has no wrapError, so [dispatchAndWait] rethrows an error from
  /// the backend instead of reporting it in the status. Both end up in
  /// [DispatchOutcome.error] here, nothing is thrown.
  Future<DispatchOutcome> dispatchAndCatch(ReduxAction<AppState> action) async {
    final fallback = l10n.error_title;
    try {
      final status = await dispatchAndWait(action);
      return (
        ok: status.isCompletedOk,
        error: status.isCompletedFailed
            ? status.originalError ?? fallback
            : null,
      );
    } catch (error) {
      return (ok: false, error: error);
    }
  }
}

extension DispatchListLoad on BuildContext {
  /// Dispatches the list load [action] builds, e.g. a refresh or the next
  /// page, and says in a snack bar why it failed, with a way to try again.
  ///
  /// A shown list stays as it was, so the snack bar is the only sign of the
  /// failure. A newer one replaces it, e.g. when scrolling asks for the next
  /// page again.
  Future<void> dispatchListLoad(
    ReduxAction<AppState> Function() action,
  ) async {
    final messenger = ScaffoldMessenger.of(this);
    final theme = Theme.of(this);
    final l10n = this.l10n;
    final status = await dispatchAndWait(action());
    if (!status.isCompletedFailed) return;
    final reason = switch (status.wrappedError) {
      final UserException error => error.message,
      _ => null,
    };
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        InfoBarFactory().createErrorText(
          theme,
          reason == null || reason.isEmpty
              ? l10n.model_page_load_failed
              : l10n.model_page_reload_failed(reason),
          action: SnackBarAction(
            label: l10n.model_page_load_retry,
            onPressed: () {
              if (mounted) dispatchListLoad(action);
            },
          ),
        ),
      );
  }
}

extension DispatchDelete on BuildContext {
  /// Dispatches the delete [action] for a delete dialog and tells whether it
  /// went through; when it didn't, the error snack bar says why.
  Future<bool> dispatchDelete(ReduxAction<AppState> action) async {
    final (:ok, :error) = await dispatchAndCatch(action);
    if (error != null && mounted) showErrorSnackBar(error);
    return ok;
  }
}
