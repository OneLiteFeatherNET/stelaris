import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Selects [model] for its detail page and drops the advancement section's
/// pending edits.
class SelectedAdvancementAction extends SelectModelAction<AdvancementModel> {
  SelectedAdvancementAction(AdvancementModel model)
    : super(advancementKind, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectAdvancementAction
    extends RemoveSelectModelAction<AdvancementModel> {
  RemoveSelectAdvancementAction() : super(advancementKind);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [AdvancementDatabaseUpdate].
class UpdateAdvancementAction extends UpdateModelAction<AdvancementModel> {
  UpdateAdvancementAction(AdvancementModel newEntry)
    : super(advancementKind, newEntry);
}

/// Refetches the first page of the advancements and replaces what was loaded.
class RefreshAdvancementAction extends RefreshListAction<AdvancementModel> {
  RefreshAdvancementAction() : super(advancementKind);
}

/// Loads the first page of the advancements when none is loaded.
class InitAdvancementAction extends InitListAction<AdvancementModel> {
  InitAdvancementAction() : super(advancementKind);
}

/// Appends the next page of the advancements. While it loads,
/// `isWaiting(LoadMoreAdvancementsAction)` is true.
class LoadMoreAdvancementsAction extends LoadMoreListAction<AdvancementModel> {
  LoadMoreAdvancementsAction() : super(advancementKind);
}

/// Creates [model] in the backend and selects it.
class AdvancementAddAction extends AddModelAction<AdvancementModel> {
  AdvancementAddAction(AdvancementModel model) : super(advancementKind, model);
}

/// Copies [source] as described by [result].
class AdvancementCopyAction extends CopyModelsAction<AdvancementModel> {
  AdvancementCopyAction(AdvancementModel source, CopyModelResult result)
    : super(advancementKind, source, result);
}

/// Deletes [model] in the backend and drops it from the list.
class AdvancementRemoveAction extends RemoveModelAction<AdvancementModel> {
  AdvancementRemoveAction(AdvancementModel model)
    : super(advancementKind, model);
}

/// Saves the selection in the backend.
class AdvancementDatabaseUpdate extends ModelDatabaseUpdate<AdvancementModel> {
  AdvancementDatabaseUpdate() : super(advancementKind);
}

/// Saves new [notes] for [model] straight from the overview.
class AdvancementNotesUpdateAction
    extends ModelNotesUpdateAction<AdvancementModel> {
  AdvancementNotesUpdateAction(AdvancementModel model, String? notes)
    : super(advancementKind, model, notes);
}
