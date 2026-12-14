import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Selects [model] for its detail page and drops the blockstate section's
/// pending edits.
class SelectBlockStateAction extends SelectModelAction<BlockStateModel> {
  SelectBlockStateAction(BlockStateModel model) : super(blockStateKind, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectBlockStateAction
    extends RemoveSelectModelAction<BlockStateModel> {
  RemoveSelectBlockStateAction() : super(blockStateKind);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [BlockStateDatabaseUpdate].
class UpdateBlockStateAction extends UpdateModelAction<BlockStateModel> {
  UpdateBlockStateAction(BlockStateModel newEntry)
    : super(blockStateKind, newEntry);
}

/// Refetches the first page of the blockstates and replaces what was loaded.
class RefreshBlockStateAction extends RefreshListAction<BlockStateModel> {
  RefreshBlockStateAction() : super(blockStateKind);
}

/// Loads the first page of the blockstates when none is loaded.
class InitBlockStateAction extends InitListAction<BlockStateModel> {
  InitBlockStateAction() : super(blockStateKind);
}

/// Appends the next page of the blockstates. While it loads,
/// `isWaiting(LoadMoreBlockStatesAction)` is true.
class LoadMoreBlockStatesAction extends LoadMoreListAction<BlockStateModel> {
  LoadMoreBlockStatesAction() : super(blockStateKind);
}

/// Creates [model] in the backend and selects it.
class BlockStateAddAction extends AddModelAction<BlockStateModel> {
  BlockStateAddAction(BlockStateModel model) : super(blockStateKind, model);
}

/// Deletes [model] in the backend and drops it from the list.
class BlockStateRemoveAction extends RemoveModelAction<BlockStateModel> {
  BlockStateRemoveAction(BlockStateModel model) : super(blockStateKind, model);
}

/// Saves the selection in the backend.
class BlockStateDatabaseUpdate extends ModelDatabaseUpdate<BlockStateModel> {
  BlockStateDatabaseUpdate() : super(blockStateKind);
}

/// Saves new [notes] for [model] straight from the overview.
class BlockStateNotesUpdateAction
    extends ModelNotesUpdateAction<BlockStateModel> {
  BlockStateNotesUpdateAction(BlockStateModel model, String? notes)
    : super(blockStateKind, model, notes);
}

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
      await dispatchAndWait(InitBlockStateAction());
    }
    while (state.blockStates.hasNextPage) {
      final before = state.blockStates;
      await dispatchAndWait(LoadMoreBlockStatesAction());
      if (identical(state.blockStates, before)) break;
    }
    return null;
  }
}
