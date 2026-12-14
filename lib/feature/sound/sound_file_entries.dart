import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/service/sound/sound_file_loader.dart';
import 'package:stelaris/api/state/actions/sound/sound_file_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/sound/selected_sound_state.dart';
import 'package:stelaris/feature/asset/loading/asset_library.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/asset/upload/asset_drop_highlight.dart';
import 'package:stelaris/feature/asset/upload/asset_file_drop_target.dart';
import 'package:stelaris/feature/asset/upload/asset_file_types.dart';
import 'package:stelaris/feature/base/page_header.dart';
import 'package:stelaris/feature/base/empty_data_widget.dart';
import 'package:stelaris/feature/base/list_load_failure.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/feature/dialogs/delete_dialog.dart';
import 'package:stelaris/feature/model/model_grid.dart';
import 'package:stelaris/feature/sound/card/sound_file_card.dart';
import 'package:stelaris/feature/sound/modal/sound_file_modal_helper.dart';
import 'package:stelaris/feature/sound/playback/sound_decoder.dart';
import 'package:stelaris/feature/sound/playback/sound_file_play_button.dart';
import 'package:stelaris/feature/sound/playback/sound_playback_controller.dart';
import 'package:stelaris/feature/sound/playback/sound_player.dart';
import 'package:stelaris/feature/sound/playback/sound_player_bar.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_queue.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';

class SoundFileEntryPage extends StatefulWidget {
  const SoundFileEntryPage({
    this.playback,
    this.soundAssetNames,
    this.shortcutsEnabled = true,
    this.library,
    this.uploadSound,
    this.pickFiles,
    super.key,
  });

  /// Plays the files; when null the page keeps its own over
  /// [ApiService.soundFileLoader] and the browser's audio.
  final SoundPlaybackController? playback;

  /// The display names of the sound assets of a project by their id; when
  /// null they are read from [AssetLibrary.shared].
  final Future<Map<String, String>> Function(String projectId)? soundAssetNames;

  /// Whether the keys play the files, see [SoundPlayerBar.shortcutsEnabled].
  final bool shortcutsEnabled;

  /// Where the sound picker reads the sounds from, [AssetLibrary.shared]
  /// when null.
  final AssetLibrary? library;

  /// Stores a sound uploaded in the picker, the backend when null.
  final AssetFileUpload? uploadSound;

  /// Opens the file dialog of the picker, the browser's when null.
  final Future<List<PendingAssetFile>> Function()? pickFiles;

  @override
  State<SoundFileEntryPage> createState() => _SoundFileEntriesState();
}

/// The sound files of the selected sound event, as cards in the grid of the
/// model pages, each with a player when it has uploaded audio.
///
/// Kept alive in its tab: the downloaded files, their waveforms and the
/// asset names live here, and switching tabs would read them all again.
class _SoundFileEntriesState extends State<SoundFileEntryPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  SoundPlaybackController? _ownPlayback;

  SoundPlaybackController get _playback =>
      widget.playback ??
      (_ownPlayback ??= SoundPlaybackController(
        loader: ApiService().soundFileLoader,
        player: SoundPlayer(),
        decoder: SoundDecoder(),
      ));

  /// The display names of the sound assets of [_namesProject] by id, and
  /// the ids already asked for, so an asset uploaded later reads them again
  /// once.
  String? _namesProject;
  Map<String, String> _assetNames = const {};
  final Set<String> _askedAssetIds = {};
  bool _loadingNames = false;

  /// The ids of the names being read.
  Set<String> _pendingAssetIds = const {};

  /// Whether a dialog of the files is open, which takes dropped files then.
  bool _dialogOpen = false;

  /// Whether every file dragged over the page is of a type that can't be a
  /// sound.
  bool _dragRejected = false;

  @override
  void dispose() {
    _ownPlayback?.dispose();
    super.dispose();
  }

  SoundPickerDeps get _pickerDeps => SoundPickerDeps(
    library: widget.library,
    upload: widget.uploadSound,
    pickFiles: widget.pickFiles,
  );

  Future<Map<String, String>> _readAssetNames(String projectId) async {
    final read = widget.soundAssetNames;
    if (read != null) return read(projectId);
    final assets = await AssetLibrary.shared.assetsOf(
      projectId,
      AssetKind.SOUND,
    );
    return {for (final asset in assets) asset.id: asset.displayName};
  }

  /// Reads the asset names when [sources] link an asset not asked for yet.
  void _loadAssetNamesFor(String? projectId, List<SoundFileSource> sources) {
    if (projectId == null || _loadingNames) return;
    if (projectId != _namesProject) {
      _namesProject = projectId;
      _assetNames = const {};
      _askedAssetIds.clear();
    }
    final missing = {
      for (final source in sources)
        if (source.assetId case final id?)
          if (!_askedAssetIds.contains(id)) id,
    };
    if (missing.isEmpty) return;
    _askedAssetIds.addAll(missing);
    _pendingAssetIds = missing;
    _loadingNames = true;
    _readAssetNames(projectId)
        .then((names) {
          if (!mounted || _namesProject != projectId) return;
          setState(() => _assetNames = names);
        })
        .catchError((Object e) {
          // Without names the cards show the keys, which still name the files.
          debugPrint('Sound asset names failed: $e');
        })
        .whenComplete(() {
          _loadingNames = false;
          if (mounted) setState(() => _pendingAssetIds = const {});
        });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return StoreConnector<AppState, SelectedSoundView>(
      vm: () => SelectedSoundState(),
      onInit: (store) => store.dispatch(InitSoundFileAction()),
      builder: (context, vm) {
        final canUpload = vm.projectId != null && vm.selected.id != null;
        return AssetFileDropTarget(
          // The dialog of a file takes its own files. It opens on the root
          // navigator, so the route of the page stays current meanwhile.
          enabled: canUpload && !_dialogOpen,
          // Dropped files open the dialog that adds them.
          onDropAll: (files) => _openAdd(files: files),
          acceptsType: acceptsSoundType,
          onRejectingChanged: (rejecting) {
            if (mounted) setState(() => _dragRejected = rejecting);
          },
          builder: (context, dragging) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PageHeader.small(
                  title: context.l10n.tab_entries,
                  actions: [
                    PageHeaderAction(
                      key: const Key('sound_files_add'),
                      icon: const Icon(Icons.add),
                      label: context.l10n.button_add,
                      primary: true,
                      onPressed: _openAdd,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: AssetDropHighlight(
                    dragging: dragging,
                    rejected: _dragRejected,
                    label: context.l10n.sound_files_drop,
                    rejectedLabel: context.l10n.sound_drop_rejected,
                    child: vm.hasNoFiles
                        ? Align(
                            alignment: Alignment.topCenter,
                            child:
                                ListLoadFailure.failed(
                                  context,
                                  InitSoundFileAction,
                                )
                                ? ListLoadFailure(
                                    loadAction: InitSoundFileAction,
                                    onRetry: () => context.dispatch(
                                      InitSoundFileAction(),
                                    ),
                                  )
                                : const EmptyDataWidget(),
                          )
                        : _buildGrid(vm),
                  ),
                ),
                if (vm.projectId case final projectId?)
                  SoundPlayerBar(
                    controller: _playback,
                    projectId: projectId,
                    sources: vm.sources.where(_isPlayable).toList(),
                    titleOf: (source) =>
                        _assetNames[source.assetId] ?? source.name,
                    onPlay: (source, {from = Duration.zero}) => _runPlayback(
                      (projectId) =>
                          _playback.play(projectId, source, from: from),
                    ),
                    onApply: _apply,
                    shortcutsEnabled: widget.shortcutsEnabled,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// The selected project, read once for an action. What the page shows
  /// takes it from the view model, so the page rebuilds only when it changes.
  String? get _projectId =>
      StoreProvider.state<AppState>(context, notify: false).selectedProject?.id;

  Widget _buildGrid(SelectedSoundView vm) {
    final projectId = vm.projectId;
    _loadAssetNamesFor(projectId, vm.sources);
    return ModelGrid<SoundFileSource>(
      items: vm.sources,
      cardHeight: SoundFileCard.height,
      hasMore: vm.hasNextPage,
      isLoadingMore: vm.isLoadingFiles,
      onLoadMore: switch (vm.nextPage) {
        final nextPage? => () => context.dispatchListLoad(nextPage),
        null => null,
      },
      itemBuilder: (context, source) => _buildFileCard(projectId, source),
    );
  }

  /// Each card waits for its own waveform; one arriving rebuilds only the
  /// card it belongs to.
  Widget _buildFileCard(String? projectId, SoundFileSource source) =>
      _WaveformSettled(
        key: ValueKey(source.id ?? source.name),
        controller: _playback,
        projectId: _isPlayable(source) ? projectId : null,
        source: source,
        builder: (context, waveformSettled, isCurrent) => SoundFileCard(
          source: source,
          assetName: _assetNames[source.assetId],
          length: _playback.readWaveformOf(source)?.duration,
          highlighted: isCurrent,
          loading:
              projectId != null &&
              (!waveformSettled || _isAssetNameLoading(source)),
          onEdit: () => _openEdit(source),
          onDelete: () => _confirmAndDelete(source),
          // Only an uploaded file has audio: an event names another sound
          // event, a file without asset e.g. a vanilla sound.
          playButton: projectId != null && _isPlayable(source)
              ? SoundFilePlayButton(
                  controller: _playback,
                  source: source,
                  onPressed: () => _togglePlay(source),
                )
              : null,
        ),
      );

  /// Opens the dialog that adds files, with dropped [files] uploading.
  void _openAdd({List<PendingAssetFile> files = const []}) => _whileOpen(
    showAddSoundsDialog(context: context, deps: _pickerDeps, files: files),
  );

  /// Opens the dialog of [source]. It stops what plays first: the sound
  /// would keep its old volume and pitch while they are edited.
  void _openEdit(SoundFileSource source) => _whileOpen(
    showSoundFileModal(context: context, source: source, deps: _pickerDeps),
  );

  /// Stops what plays and notes that [dialog] is open until it closes.
  void _whileOpen(Future<void> dialog) {
    _playback.stop();
    setState(() => _dialogOpen = true);
    dialog.whenComplete(() {
      if (mounted) setState(() => _dialogOpen = false);
    });
  }

  /// Whether the card of [source] still waits for its asset name. A failed
  /// read lets the card show.
  bool _isAssetNameLoading(SoundFileSource source) {
    final assetId = source.assetId;
    if (assetId == null || _assetNames.containsKey(assetId)) return false;
    return _pendingAssetIds.contains(assetId) ||
        !_askedAssetIds.contains(assetId);
  }

  static bool _isPlayable(SoundFileSource source) =>
      source.type == 'file' && source.assetId != null;

  Future<void> _togglePlay(SoundFileSource source) =>
      _runPlayback((projectId) => _playback.toggle(projectId, source));

  /// Runs [playback] in the selected project and reports what goes wrong.
  Future<void> _runPlayback(
    Future<void> Function(String projectId) playback,
  ) async {
    final projectId = _projectId;
    if (projectId == null) return;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    try {
      await playback(projectId);
    } on SoundFileUnavailableException catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.sound_play_unavailable(e.key))),
      );
    } catch (e) {
      debugPrint('Sound playback failed: $e');
      messenger.showSnackBar(SnackBar(content: Text(l10n.sound_play_failed)));
    }
  }

  /// Saves the volume and pitch tried out in the player bar to the file.
  Future<void> _apply(SoundFileSource updated) async {
    final (:ok, :error) = await context.dispatchAndCatch(
      SoundFileUpdateAction(updated),
    );
    if (!mounted) return;
    if (error != null) {
      context.showErrorSnackBar(error);
      return;
    }
    if (!ok) return;
    final saved = StoreProvider.state<AppState>(context, notify: false)
        .selectedSoundEvent
        ?.files
        .items
        .where((file) => file.id == updated.id)
        .firstOrNull;
    _playback.replaceCurrent(saved ?? updated);
  }

  /// Asks in the delete dialog of the other lists before [source] is
  /// unlinked; an uploaded sound it plays stays in the project.
  void _confirmAndDelete(SoundFileSource source) {
    final name = _assetNames[source.assetId] ?? source.name;
    showDialog<bool>(
      context: context,
      builder: (context) => DeleteDialog<SoundFileSource>(
        title: context.l10n.sound_file_delete_title,
        header: [
          TextSpan(text: context.l10n.delete_dialog_first_line),
          TextSpan(
            text: name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: context.l10n.delete_dialog_entry),
          if (source.assetId != null)
            TextSpan(text: ' ${context.l10n.sound_file_delete_body}'),
        ],
        value: source,
        successfully: (value) =>
          context.dispatchDelete(SoundFileSourceDeleteAction(value)),
      ),
    );
  }
}

/// Builds [builder] with whether the waveform of [source] is read or failed
/// and whether it is the file in the player bar, and only again when one of
/// them changes, not on every change of [controller].
///
/// Starts reading the waveform; without a [projectId] there is none to wait
/// for.
class _WaveformSettled extends StatefulWidget {
  const _WaveformSettled({
    required this.controller,
    required this.projectId,
    required this.source,
    required this.builder,
    super.key,
  });

  final SoundPlaybackController controller;
  final String? projectId;
  final SoundFileSource source;
  final Widget Function(BuildContext context, bool settled, bool isCurrent)
  builder;

  @override
  State<_WaveformSettled> createState() => _WaveformSettledState();
}

class _WaveformSettledState extends State<_WaveformSettled> {
  late bool _settled;
  late bool _isCurrent;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onPlayback);
    _read();
  }

  @override
  void didUpdateWidget(_WaveformSettled oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onPlayback);
      widget.controller.addListener(_onPlayback);
    }
    _read();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onPlayback);
    super.dispose();
  }

  bool get _settledNow =>
      widget.projectId == null ||
      widget.controller.isWaveformSettled(widget.source);

  bool get _isCurrentNow => widget.controller.current == widget.source;

  void _read() {
    _isCurrent = _isCurrentNow;
    _settled = _settledNow;
    if (_settled) return;
    widget.controller.waveformOf(widget.projectId!, widget.source).ignore();
  }

  void _onPlayback() {
    final settled = _settledNow;
    final isCurrent = _isCurrentNow;
    if (settled != _settled || isCurrent != _isCurrent) {
      setState(() {
        _settled = settled;
        _isCurrent = isCurrent;
      });
    }
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, _settled, _isCurrent);
}
