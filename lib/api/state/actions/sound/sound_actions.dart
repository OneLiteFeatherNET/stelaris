import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Selects [model] for its detail page and drops the sound section's
/// pending edits.
class SelectSoundAction extends SelectModelAction<SoundEventModel> {
  SelectSoundAction(SoundEventModel model) : super(soundKind, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectedSoundEvent
    extends RemoveSelectModelAction<SoundEventModel> {
  RemoveSelectedSoundEvent() : super(soundKind);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [SoundDatabaseUpdate].
class UpdateSoundAction extends UpdateModelAction<SoundEventModel> {
  UpdateSoundAction(SoundEventModel newEntry) : super(soundKind, newEntry);
}

/// Refetches the first page of the sound events and replaces what was loaded.
class RefreshSoundAction extends RefreshListAction<SoundEventModel> {
  RefreshSoundAction() : super(soundKind);
}

/// Loads the first page of the sound events when none is loaded.
class InitSoundAction extends InitListAction<SoundEventModel> {
  InitSoundAction() : super(soundKind);
}

/// Appends the next page of the sound events. While it loads,
/// `isWaiting(LoadMoreSoundEventsAction)` is true.
class LoadMoreSoundEventsAction extends LoadMoreListAction<SoundEventModel> {
  LoadMoreSoundEventsAction() : super(soundKind);
}

/// Creates [model] in the backend and selects it.
class SoundAddAction extends AddModelAction<SoundEventModel> {
  SoundAddAction(SoundEventModel model) : super(soundKind, model);
}

/// Copies [source] as described by [result].
class SoundCopyAction extends CopyModelsAction<SoundEventModel> {
  SoundCopyAction(SoundEventModel source, CopyModelResult result)
    : super(soundKind, source, result);
}

/// Deletes [model] in the backend and drops it from the list.
class SoundRemoveAction extends RemoveModelAction<SoundEventModel> {
  SoundRemoveAction(SoundEventModel model) : super(soundKind, model);
}

/// Saves the selection in the backend.
class SoundDatabaseUpdate extends ModelDatabaseUpdate<SoundEventModel> {
  SoundDatabaseUpdate() : super(soundKind);
}

/// Saves new [notes] for [model] straight from the overview.
class SoundNotesUpdateAction extends ModelNotesUpdateAction<SoundEventModel> {
  SoundNotesUpdateAction(SoundEventModel model, String? notes)
    : super(soundKind, model, notes);
}
