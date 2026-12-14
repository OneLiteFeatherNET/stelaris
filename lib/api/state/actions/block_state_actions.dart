import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';

final _blockStates = ModelKind<BlockStateModel>(
  of: (state) => state.blockStates,
  withList: (state, list) => state.copyWith(blockStates: list),
  api: () => ApiService().blockStateApi,
  selectedOf: (state) => state.selectedBlockState,
  withSelected: (state, model) => state.copyWith(selectedBlockState: model),
  entry: NavigationEntry.blockstates,
);

/// Selects [model] for its detail page and drops the blockstate section's
/// pending edits.
class SelectBlockStateAction extends SelectModelAction<BlockStateModel> {
  SelectBlockStateAction(BlockStateModel model) : super(_blockStates, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectBlockStateAction
    extends RemoveSelectModelAction<BlockStateModel> {
  RemoveSelectBlockStateAction() : super(_blockStates);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [BlockStateDatabaseUpdate].
class UpdateBlockStateAction extends UpdateModelAction<BlockStateModel> {
  UpdateBlockStateAction(BlockStateModel newEntry)
    : super(_blockStates, newEntry);
}

/// Refetches the first page of the blockstates and replaces what was loaded.
class RefreshBlockStateAction extends RefreshListAction<BlockStateModel> {
  RefreshBlockStateAction() : super(_blockStates);
}

/// Loads the first page of the blockstates when none is loaded.
class InitBlockStateAction extends InitListAction<BlockStateModel> {
  InitBlockStateAction() : super(_blockStates);
}

/// Appends the next page of the blockstates. While it loads,
/// `isWaiting(LoadMoreBlockStatesAction)` is true.
class LoadMoreBlockStatesAction extends LoadMoreListAction<BlockStateModel> {
  LoadMoreBlockStatesAction() : super(_blockStates);
}

/// Creates [model] in the backend and selects it.
class BlockStateAddAction extends AddModelAction<BlockStateModel> {
  BlockStateAddAction(BlockStateModel model) : super(_blockStates, model);
}

/// Deletes [model] in the backend and drops it from the list.
class BlockStateRemoveAction extends RemoveModelAction<BlockStateModel> {
  BlockStateRemoveAction(BlockStateModel model) : super(_blockStates, model);
}

/// Saves the selection in the backend.
class BlockStateDatabaseUpdate extends ModelDatabaseUpdate<BlockStateModel> {
  BlockStateDatabaseUpdate() : super(_blockStates);
}

/// Saves new [notes] for [model] straight from the overview.
class BlockStateNotesUpdateAction
    extends ModelNotesUpdateAction<BlockStateModel> {
  BlockStateNotesUpdateAction(BlockStateModel model, String? notes)
    : super(_blockStates, model, notes);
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
