import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/service/client/sound_client_api.dart';
import 'package:stelaris/api/state/app_state.dart';

/// Loads the first page of files of the selected sound event when none is
/// loaded. A failed load doesn't throw, see [ReportsListLoadFailure].
class InitSoundFileAction extends ReduxAction<AppState>
    with ReportsListLoadFailure {
  @override
  Future<AppState?> reduce() async {
    if (state.selectedSoundEvent == null) return null;

    final SoundEventModel model = state.selectedSoundEvent!;

    if (model.files.items.isNotEmpty) return null;

    final soundClient = ApiService().soundApi as SoundClientApi;
    final PaginatedResult<SoundFileSource> files = await soundClient.getFiles(
      model.id!,
    );

    // Another sound event was selected, or its files changed, while they
    // loaded, so the page no longer belongs to them.
    final SoundEventModel? current = _stillSelected(state, model);
    if (current == null || !identical(current.files, model.files)) {
      return null;
    }

    return state.copyWith(
      selectedSoundEvent: current.copyWith(
        files: model.files.copyWith(
          items: List.of(model.files.items, growable: true)
            ..addAll(files.items),
          currentPage: files.currentPage,
          totalPages: files.totalPages,
          totalItems: files.totalItems,
        ),
      ),
    );
  }
}

class SoundFileLinkAction extends ReduxAction<AppState> {
  final SoundFileSource source;

  /// The sound event to link [source] to, the selected one when null. A
  /// file uploaded for one event still goes there when another was
  /// selected meanwhile.
  final String? eventId;

  SoundFileLinkAction(this.source, {this.eventId});

  @override
  Future<AppState?> reduce() async {
    final String? eventId = this.eventId ?? state.selectedSoundEvent?.id;
    if (eventId == null) return null;

    final SoundClientApi soundApi = ApiService().soundApi as SoundClientApi;
    final SoundFileSource linkedFile = await soundApi.linkFile(
      eventId,
      source,
    );

    final SoundEventModel? current = state.selectedSoundEvent;
    if (current == null || current.id != eventId) return null;

    return state.copyWith(
      selectedSoundEvent: current.copyWith(
        files: current.files.adding(linkedFile),
      ),
    );
  }
}

class SoundFileUpdateAction extends ReduxAction<AppState> {
  final SoundFileSource soundFile;

  SoundFileUpdateAction(this.soundFile);

  @override
  Future<AppState?> reduce() async {
    if (state.selectedSoundEvent == null) return null;

    final SoundEventModel soundModel = state.selectedSoundEvent!;
    final SoundClientApi soundApi = ApiService().soundApi as SoundClientApi;

    // Call the API to update the file
    final SoundFileSource updatedFile = await soundApi.updateFile(
      soundModel.id!,
      soundFile,
    );

    final SoundEventModel? current = _stillSelected(state, soundModel);
    if (current == null) return null;

    return state.copyWith(
      selectedSoundEvent: current.copyWith(
        files: current.files.replacingWhere(
          (file) => file.id == updatedFile.id,
          updatedFile,
        ),
      ),
    );
  }
}

class SoundFileSourceDeleteAction extends ReduxAction<AppState> {
  final SoundFileSource soundFile;

  SoundFileSourceDeleteAction(this.soundFile);

  @override
  Future<AppState?> reduce() async {
    if (state.selectedSoundEvent == null) return null;

    final SoundEventModel model = state.selectedSoundEvent!;
    final soundClient = ApiService().soundApi as SoundClientApi;

    final SoundFileSource deletedFile = await soundClient.deleteFile(
      model.id!,
      soundFile,
    );
    final reloadedPage = await reloadLastPage(
      model.files,
      (page, size) => soundClient.getFiles(model.id!, page, size),
    );

    final SoundEventModel? current = _stillSelected(state, model);
    if (current == null) return null;

    final remaining = current.files.removingWhere(
      (file) => file.id == deletedFile.id,
    );
    return state.copyWith(
      selectedSoundEvent: current.copyWith(
        files: reloadedPage == null
            ? remaining
            : remaining.refilled(reloadedPage, idOf: (file) => file.id),
      ),
    );
  }
}

/// Appends the page [pageToLoad] of files to the selected sound event.
///
/// While it loads, `isWaiting(LoadMoreSoundFiles)` is true, and another one
/// dispatched meanwhile is dropped. A failed load doesn't throw, see
/// [ReportsListLoadFailure].
class LoadMoreSoundFiles extends ReduxAction<AppState>
    with NonReentrant, ReportsListLoadFailure {
  LoadMoreSoundFiles({required this.pageToLoad, this.pageSize = 1});

  final int pageToLoad;
  final int pageSize;

  @override
  Future<AppState?> reduce() async {
    if (state.selectedSoundEvent == null) return null;

    final SoundEventModel model = state.selectedSoundEvent!;
    final soundClient = ApiService().soundApi as SoundClientApi;
    final PaginatedResult<SoundFileSource> files = await soundClient.getFiles(
      model.id!,
      pageToLoad,
      pageSize,
    );

    // Another sound event was selected, or its files changed, while the
    // page loaded, so the page no longer continues them.
    final SoundEventModel? current = _stillSelected(state, model);
    if (current == null || !identical(current.files, model.files)) {
      return null;
    }

    final updatedSoundEvent = current.copyWith(
      files: model.files.append(files, idOf: (file) => file.id),
    );

    return state.copyWith(selectedSoundEvent: updatedSoundEvent);
  }
}

/// The selected sound event when it is still [model], as it is now. A
/// request made for [model] applies to it, so form edits made while the
/// request ran are kept. Null when another sound event was selected
/// meanwhile, which the response doesn't belong to.
SoundEventModel? _stillSelected(AppState state, SoundEventModel model) {
  final SoundEventModel? current = state.selectedSoundEvent;
  return current != null && current.id == model.id ? current : null;
}
