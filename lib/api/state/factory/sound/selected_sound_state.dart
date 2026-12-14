import 'package:async_redux/async_redux.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/sound/sound_file_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/sound/sound_general_page.dart';

/// The [SelectedSoundState] is a factory class that creates a view model for the currently selected sound event.
/// It extends [VmFactory] and is used to provide the selected sound event's details to the view.
class SelectedSoundState
    extends VmFactory<AppState, SoundGeneralPage, SelectedSoundView> {
  SelectedSoundState();

  @override
  SelectedSoundView fromStore() {
    final selectedEvent = state.selectedSoundEvent;
    final bool isLoadingFiles = isWaiting(LoadMoreSoundFiles);

    return SelectedSoundView(
      selected: state.selectedSoundEvent!,
      isLoadingFiles: isLoadingFiles,
      projectId: state.selectedProject?.id,
      nextPage:
          selectedEvent != null &&
              selectedEvent.id != null &&
              selectedEvent.files.hasNextPage
          ? () => LoadMoreSoundFiles(
              pageToLoad: selectedEvent.files.currentPage + 1,
              pageSize: selectedEvent.files.pageSize > 0
                  ? selectedEvent.files.pageSize
                  : 20,
            )
          : null,
    );
  }
}

/// The [SelectedSoundView] is a view model that represents the currently selected sound event.
/// It extends [Vm] and provides properties to access the selected sound event's details.
///
/// It includes additional methods to help determine if the selected sound event has associated sound files
class SelectedSoundView extends Vm {
  SelectedSoundView({
    required this.selected,
    required this.isLoadingFiles,
    required this.projectId,
    required this.nextPage,
  }) : super(
         equals: [
           selected,
           selected.files.items.length,
           isLoadingFiles,
           projectId,
         ],
       );

  final SoundEventModel selected;
  /// Builds the action that loads the next page of files, null when all are
  /// loaded.
  final LoadMoreSoundFiles Function()? nextPage;

  /// The selected project, which the files are played and uploaded in.
  final String? projectId;

  /// Returns a boolean indicator if the selected sound event contains sound files or not.
  bool get hasNoFiles => selected.files.items.isEmpty;

  /// Internal variable to hold the paginated result of sound files
  PaginatedResult<SoundFileSource> get _fileResults => selected.files;

  /// Returns a list of sound file sources associated with the selected sound event.
  List<SoundFileSource> get sources => _fileResults.items;

  /// Returns the count of sound files associated with the selected sound event.
  int get fileCount => selected.files.items.length;

  /// Indication if there are more pages of sound files to load
  bool get hasNextPage => _fileResults.hasNextPage;

  /// Whether the next page of sound files is loading.
  final bool isLoadingFiles;

  /// Provides access to a specific sound file source by its index.
  /// If the index is out of bounds, it throws a [RangeError].
  SoundFileSource operator [](int index) {
    if (index < 0 || index >= fileCount) {
      throw RangeError.index(index, sources, 'index', null, fileCount);
    }
    return sources[index];
  }
}
