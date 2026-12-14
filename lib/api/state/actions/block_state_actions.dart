import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/state/model_kinds.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/app_state.dart';

/// Loads the pages of the blockstates that are still missing, so every
/// context of a block is known: the overlaps between them and their count
/// would miss the ones on a page not loaded yet.
///
/// A project holds few blockstates, so this costs only a few requests. It
/// stops early when a page brings nothing new, e.g. while a load-more of the
/// list is still running.
class LoadAllBlockStatesAction extends ReduxAction<AppState> with NonReentrant {
  @override
  Future<AppState?> reduce() async {
    if (state.blockStates.items.isEmpty) {
      await dispatchAndWait(InitListAction(blockStateKind));
    }
    while (state.blockStates.hasNextPage) {
      final before = state.blockStates;
      await dispatchAndWait(LoadMoreListAction(blockStateKind));
      if (identical(state.blockStates, before)) break;
    }
    return null;
  }
}
