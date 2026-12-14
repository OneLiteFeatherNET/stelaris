import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

final _sounds = ModelKind<SoundEventModel>(
  of: (state) => state.soundEvents,
  withList: (state, list) => state.copyWith(soundEvents: list),
  api: () => ApiService().soundApi,
  selectedOf: (state) => state.selectedSoundEvent,
  withSelected: (state, model) => state.copyWith(selectedSoundEvent: model),
  entry: NavigationEntry.sound,
  keepLoaded: (saved, local) => saved.copyWith(files: local.files),
);

/// Selects [model] for its detail page and drops the sound section's
/// pending edits.
class SelectSoundAction extends SelectModelAction<SoundEventModel> {
  SelectSoundAction(SoundEventModel model) : super(_sounds, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectedSoundEvent
    extends RemoveSelectModelAction<SoundEventModel> {
  RemoveSelectedSoundEvent() : super(_sounds);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [SoundDatabaseUpdate].
class UpdateSoundAction extends UpdateModelAction<SoundEventModel> {
  UpdateSoundAction(SoundEventModel newEntry) : super(_sounds, newEntry);
}

/// Refetches the first page of the sound events and replaces what was loaded.
class RefreshSoundAction extends RefreshListAction<SoundEventModel> {
  RefreshSoundAction() : super(_sounds);
}

/// Loads the first page of the sound events when none is loaded.
class InitSoundAction extends InitListAction<SoundEventModel> {
  InitSoundAction() : super(_sounds);
}

/// Appends the next page of the sound events. While it loads,
/// `isWaiting(LoadMoreSoundEventsAction)` is true.
class LoadMoreSoundEventsAction extends LoadMoreListAction<SoundEventModel> {
  LoadMoreSoundEventsAction() : super(_sounds);
}

/// Creates [model] in the backend and selects it.
class SoundAddAction extends AddModelAction<SoundEventModel> {
  SoundAddAction(SoundEventModel model) : super(_sounds, model);
}

/// Copies [source] as described by [result].
class SoundCopyAction extends CopyModelsAction<SoundEventModel> {
  SoundCopyAction(SoundEventModel source, CopyModelResult result)
    : super(_sounds, source, result);
}

/// Deletes [model] in the backend and drops it from the list.
class SoundRemoveAction extends RemoveModelAction<SoundEventModel> {
  SoundRemoveAction(SoundEventModel model) : super(_sounds, model);
}

/// Saves the selection in the backend.
class SoundDatabaseUpdate extends ModelDatabaseUpdate<SoundEventModel> {
  SoundDatabaseUpdate() : super(_sounds);
}

/// Saves new [notes] for [model] straight from the overview.
class SoundNotesUpdateAction extends ModelNotesUpdateAction<SoundEventModel> {
  SoundNotesUpdateAction(SoundEventModel model, String? notes)
    : super(_sounds, model, notes);
}
