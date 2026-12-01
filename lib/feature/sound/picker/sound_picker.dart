import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/model/problem_detail.dart';
import 'package:stelaris/feature/asset/loading/asset_library.dart';
import 'package:stelaris/feature/asset/picker/asset_card_flash.dart';
import 'package:stelaris/feature/asset/picker/asset_sort.dart';
import 'package:stelaris/feature/asset/picker/pick_asset_file.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/asset/upload/asset_drop_info_line.dart';
import 'package:stelaris/feature/asset/upload/asset_file_drop_target.dart';
import 'package:stelaris/feature/asset/upload/asset_file_types.dart';
import 'package:stelaris/feature/base/dialog/form_dialog.dart';
import 'package:stelaris/feature/base/search/dialog_search_bar.dart';
import 'package:stelaris/feature/asset/upload/asset_drop_highlight.dart';
import 'package:stelaris/feature/sound/picker/sound_picker_cards.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_card.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_queue.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Takes the [sounds] chosen to add; each is linked with
/// [defaultSoundValues] and changed afterwards on its card.
typedef SoundsAdded = void Function(List<AssetModel> sounds);

/// The values an added sound starts with.
const SoundFileSource defaultSoundValues = SoundFileSource(
  name: '',
  volume: 1,
  pitch: 1,
  weight: 1,
  attenuationDistance: 16,
  preload: false,
  type: 'file',
);

Future<List<PendingAssetFile>> _pickOgg() => pickAssetFiles(accept: '.ogg');

/// Lets the user choose uploaded sounds of [projectId] from a grid of cards
/// and upload new ones into it, like the texture picker.
///
/// With [onAdd] several sounds are chosen and added with
/// [defaultSoundValues]; with [onPicked] one is chosen,
/// e.g. for the file being edited. New files, picked with Upload or dropped
/// on the dialog, are stored under [keyFolder] of [namespace] and selected
/// once stored. [initialFiles] are uploaded on opening, e.g. dropped on the
/// page. [onManual] leads to adding a file without an uploaded sound.
class SoundPicker extends StatefulWidget {
  const SoundPicker({
    required this.projectId,
    required this.namespace,
    required this.onCancel,
    this.onAdd,
    this.onPicked,
    this.onManual,
    this.embedded = false,
    this.selectedKey,
    this.inEventIds = const {},
    this.keyFolder = 'sound',
    this.initialFiles = const [],
    this.library,
    this.upload,
    this.pickFiles,
    super.key,
  }) : assert(
         (onAdd == null) != (onPicked == null),
         'Either several sounds are added or one is picked',
       );

  final String projectId;
  final String? namespace;
  final VoidCallback onCancel;
  final SoundsAdded? onAdd;
  final ValueChanged<AssetModel>? onPicked;
  final VoidCallback? onManual;

  /// Shows a back button leading to [onCancel], as the user came from
  /// another content of the same dialog.
  final bool embedded;

  /// The key of the sound selected on opening.
  final String? selectedKey;

  /// The sounds the files of the sound event already play.
  final Set<String> inEventIds;
  final String keyFolder;
  final List<PendingAssetFile> initialFiles;

  /// The asset library to load from, [AssetLibrary.shared] when null.
  final AssetLibrary? library;

  /// Stores a new sound, through [ApiService.assetApi] when null.
  final AssetFileUpload? upload;

  /// Opens the file dialog for `.ogg` files, the browser's when null.
  final Future<List<PendingAssetFile>> Function()? pickFiles;

  @override
  State<SoundPicker> createState() => _SoundPickerState();
}

/// The widest a card gets before another column fits.
const double _maxCardExtent = 280;

/// The space between two cards, across and down.
const double _spacing = 12;

/// The space between the cards and the frame shown while files are dragged.
const double _dropGap = 6;

/// The share of the window the dialog takes at most.
const double _heightShare = 0.85;

/// The height of the dialog around its content: title, bar and buttons.
const double _chromeHeight = 260;

/// The lowest the content gets, on a small window.
const double _minContentHeight = 300;

class _SoundPickerState extends State<SoundPicker> {
  late final AssetLibrary _library = widget.library ?? AssetLibrary.shared;
  late final AssetUploadQueue _uploads = AssetUploadQueue(
    extension: '.ogg',
    upload: widget.upload ?? _uploadSound,
    onStored: _onStored,
    findSame: _sameSound,
    onAlreadyStored: _onAlreadyStored,
  );
  final TextEditingController _search = TextEditingController();
  final ScrollController _grid = ScrollController();

  /// Lets the card of a sound a dropped file already was glow.
  final AssetFlashController _flash = AssetFlashController();

  /// The sound the grid scrolls to once it is built, null when it stays.
  String? _revealId;

  List<AssetModel> _sounds = const [];
  bool _loading = true;
  ProblemDetail? _loadError;
  String _query = '';
  AssetSort _sort = AssetSort.key;

  /// The ids of the selected sounds, in the order they were selected. Only
  /// the cards and the action listen, so a tap rebuilds neither the dialog
  /// nor the other cards.
  final ValueNotifier<List<String>> _selection = ValueNotifier(const []);

  /// Whether every dragged file is of a type that can't be uploaded.
  bool _rejecting = false;

  /// Keeps the `.ogg` of dropped files and says how many others were
  /// skipped.
  final AssetDropInfoController _dropInfo = AssetDropInfoController(
    extension: '.ogg',
  );

  bool get _multiple => widget.onAdd != null;

  @override
  void initState() {
    super.initState();
    _uploads.addListener(_onUploadsChanged);
    _load();
    if (widget.initialFiles.isNotEmpty) _enqueue(widget.initialFiles);
  }

  @override
  void dispose() {
    _uploads
      ..removeListener(_onUploadsChanged)
      ..dispose();
    _search.dispose();
    _selection.dispose();
    _dropInfo.dispose();
    _flash.dispose();
    _grid.dispose();
    super.dispose();
  }

  void _onUploadsChanged() {
    if (mounted) setState(() {});
  }

  Future<AssetModel> _uploadSound({
    required String key,
    required String displayName,
    required String fileName,
    required List<int> bytes,
    ProgressCallback? onSendProgress,
  }) => ApiService().assetApi.upload(
    widget.projectId,
    key: key,
    displayName: displayName,
    fileName: fileName,
    bytes: bytes,
    onSendProgress: onSendProgress,
  );

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final sounds = await _library.assetsOf(widget.projectId, AssetKind.SOUND);
      if (!mounted) return;
      setState(() {
        // Sounds stored while the list loaded stay.
        _sounds = [
          ...sounds,
          for (final sound in _sounds)
            if (sounds.every((loaded) => loaded.id != sound.id)) sound,
        ];
        _loading = false;
      });
      if (widget.selectedKey case final key? when _selection.value.isEmpty) {
        final selected = _sounds.where((sound) => sound.key == key);
        if (selected.isNotEmpty) _selection.value = [selected.first.id];
      }
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _loadError = error is DioException
            ? ProblemDetail.fromDioException(error)
            : null;
        _loading = false;
      });
      if (_loadError == null) debugPrint('Sounds failed to load: $error');
    }
  }

  /// Uploads the `.ogg` of [files]; the info line says how many others were
  /// skipped.
  void _enqueue(List<PendingAssetFile> files) {
    final sounds = _dropInfo.take(files);
    if (sounds.isEmpty) return;
    _uploads.add(
      sounds,
      namespace: widget.namespace,
      folder: widget.keyFolder,
    );
  }

  Future<void> _chooseFiles() async {
    final files = await (widget.pickFiles ?? _pickOgg)();
    if (!mounted || files.isEmpty) return;
    _enqueue(files);
  }

  /// The uploaded sound with the content of the sha1 [hash], so the same
  /// file dropped again is chosen instead of stored twice.
  AssetModel? _sameSound(String hash) {
    for (final sound in _sounds) {
      if (sound.sha1.toLowerCase() == hash) return sound;
    }
    return null;
  }

  /// Chooses the sound that already holds the content of [fileName], says
  /// so in the info line, scrolls to its card and lets it glow.
  void _onAlreadyStored(String fileName, AssetModel sound) {
    if (!mounted) return;
    _dropInfo.alreadyStored(fileName, sound.displayName);
    _revealId = sound.id;
    _onStored(sound);
    _flash.flash(sound.id);
  }

  /// Lists a stored sound and selects it, as it was uploaded to be used.
  void _onStored(AssetModel sound) {
    if (!mounted) return;
    setState(() {
      _sounds = [sound, ..._sounds.where((listed) => listed.id != sound.id)];
    });
    _selection.value = _multiple
        ? [..._selection.value.where((id) => id != sound.id), sound.id]
        : [sound.id];
  }

  void _tap(AssetModel sound) {
    final selected = _selection.value;
    if (!_multiple) {
      _selection.value = [sound.id];
    } else if (selected.contains(sound.id)) {
      _selection.value = [...selected.where((id) => id != sound.id)];
    } else {
      _selection.value = [...selected, sound.id];
    }
  }

  List<AssetModel> get _selected => [
    for (final id in _selection.value)
      ..._sounds.where((sound) => sound.id == id),
  ];

  void _submit() {
    final selected = _selected;
    if (selected.isEmpty || _uploads.busy) return;
    if (widget.onPicked case final onPicked?) {
      onPicked(selected.first);
      return;
    }
    widget.onAdd!(selected);
  }

  /// The sounds matching the search, in the chosen order.
  List<AssetModel> get _matching {
    final query = _query;
    return [
      for (final sound in _sounds)
        if (query.isEmpty ||
            sound.displayName.toLowerCase().contains(query) ||
            sound.key.toLowerCase().contains(query))
          sound,
    ]..sort(_sort.comparator);
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * _heightShare;
    // Fixed, so the dialog keeps its height while the search narrows the
    // grid down.
    final contentHeight = math.max(
      _minContentHeight,
      maxHeight - _chromeHeight,
    );
    // Only the action follows the selection; the content is handed through,
    // so a tap builds neither the grid nor the values again.
    // Escape and a tap beside an embedded picker go back, as its back
    // button does.
    return PopScope(
      canPop: !widget.embedded,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) widget.onCancel();
      },
      child: _buildDialog(context, contentHeight, maxHeight),
    );
  }

  Widget _buildDialog(
    BuildContext context,
    double contentHeight,
    double maxHeight,
  ) {
    final l10n = context.l10n;
    return ValueListenableBuilder(
      valueListenable: _selection,
      child: _buildContent(contentHeight),
      builder: (context, selection, content) {
        final count = _selected.length;
        final ready = count > 0 && !_uploads.busy;
        return FormDialog(
          title: _multiple
              ? l10n.sound_picker_title
              : l10n.asset_picker_title_sound,
          maxWidth: 900,
          maxHeight: maxHeight,
          leading: widget.embedded
              ? IconButton(
                  key: const Key('sound_picker_back'),
                  tooltip: l10n.asset_picker_back_out,
                  onPressed: widget.onCancel,
                  icon: const Icon(Icons.arrow_back),
                )
              : null,
          titleActions: _titleActions(context),
          header: _buildSearch(context),
          onCancel: widget.onCancel,
          actionIcon: _multiple ? Icons.add : null,
          actionLabel: !_multiple
              ? l10n.asset_picker_choose
              : count == 0
              ? l10n.button_add
              : l10n.sound_picker_add(count),
          onSubmit: ready ? _submit : null,
          content: content!,
        );
      },
    );
  }

  /// The hint that files can be dropped, and the grid they are dropped on.
  Widget _buildContent(double height) => SizedBox(
    height: height,
    child: AssetFileDropTarget(
      onDropAll: _enqueue,
      acceptsType: acceptsSoundType,
      onRejectingChanged: (rejecting) {
        if (mounted) setState(() => _rejecting = rejecting);
      },
      builder: (context, dragging) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildDropHint(context),
          const SizedBox(height: 4),
          Expanded(
            child: AssetDropHighlight(
              dragging: dragging,
              rejected: _rejecting,
              label: context.l10n.sound_picker_drop,
              gap: _dropGap,
              rejectedLabel: context.l10n.sound_drop_rejected,
              child: _buildBody(context),
            ),
          ),
        ],
      ),
    ),
  );

  /// Says that files can be dropped on the dialog, with a link to the file
  /// dialog, or for a while how many files were skipped as not `.ogg`.
  Widget _buildDropHint(BuildContext context) {
    final l10n = context.l10n;
    return AssetDropInfoLine(
      controller: _dropInfo,
      hint: l10n.sound_picker_upload,
      skippedMessage: l10n.sound_picker_skipped,
      chooseLabel: l10n.asset_picker_choose_files,
      chooseKey: const Key('sound_picker_upload'),
      onChoose: _chooseFiles,
    );
  }

  List<Widget> _titleActions(BuildContext context) {
    final l10n = context.l10n;
    return [
      if (widget.onManual case final onManual?)
        Tooltip(
          message: l10n.sound_picker_manual,
          child: TextButton.icon(
            key: const Key('sound_picker_manual'),
            onPressed: onManual,
            icon: const Icon(Icons.edit_note),
            label: Text(l10n.sound_picker_manual_label),
          ),
        ),
    ];
  }

  Widget _buildSearch(BuildContext context) {
    final l10n = context.l10n;
    return DialogSearchBar(
      key: const Key('sound_picker_search'),
      controller: _search,
      hintText: l10n.asset_picker_search,
      trailing: [
        if (_query.isNotEmpty)
          IconButton(
            tooltip: l10n.asset_picker_search_clear,
            onPressed: () {
              _search.clear();
              setState(() => _query = '');
            },
            icon: const Icon(Icons.close),
          ),
        _buildSortMenu(context),
      ],
      onChanged: (text) => setState(() => _query = text.trim().toLowerCase()),
    );
  }

  /// The order of the grid, like the texture picker.
  Widget _buildSortMenu(BuildContext context) {
    final l10n = context.l10n;
    return MenuAnchor(
      menuChildren: assetSortMenuItems(
        context,
        current: _sort,
        onSelected: (sort) => setState(() => _sort = sort),
        keyPrefix: 'sound_picker_sort_',
      ),
      builder: (context, controller, _) => SizedBox(
        // The anchor would stretch the button to the bar's height otherwise.
        width: 32,
        height: 32,
        child: IconButton(
          key: const Key('sound_picker_sort'),
          padding: EdgeInsets.zero,
          isSelected: _sort != AssetSort.key,
          icon: const Icon(Icons.sort),
          tooltip: l10n.sound_picker_sort,
          onPressed: () =>
              controller.isOpen ? controller.close() : controller.open(),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;
    if (_loading && _sounds.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_loadError case final problem? when _sounds.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.asset_picker_load_failed_sound),
            Text(problem.displayMessage),
            TextButton(onPressed: _load, child: Text(l10n.asset_picker_retry)),
          ],
        ),
      );
    }
    final uploads = _uploads.uploads;
    if (_sounds.isEmpty && uploads.isEmpty) {
      return Center(
        child: Text(l10n.sound_picker_empty, textAlign: TextAlign.center),
      );
    }
    final matching = _matching;
    if (matching.isEmpty && uploads.isEmpty) {
      return Center(child: Text(l10n.asset_picker_no_match));
    }
    // The files being uploaded first, where their sounds will appear.
    final items = <Object>[...uploads, ...matching];
    return LayoutBuilder(
      builder: (context, constraints) {
        _reveal(items, constraints.maxWidth);
        return _buildGrid(context, items);
      },
    );
  }

  /// Scrolls the grid once to [_revealId], the row it is in worked out from
  /// the columns of a grid [width] wide.
  void _reveal(List<Object> items, double width) {
    final id = _revealId;
    if (id == null) return;
    final index = items.indexWhere(
      (item) => item is AssetModel && item.id == id,
    );
    // E.g. filtered out by the search.
    if (index < 0) return;
    _revealId = null;
    final columns = math.max(1, (width / (_maxCardExtent + _spacing)).ceil());
    final offset = (index ~/ columns) * (soundPickerCardHeight + _spacing);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_grid.hasClients) return;
      final position = _grid.position;
      _grid.animateTo(
        offset.clamp(position.minScrollExtent, position.maxScrollExtent),
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Widget _buildGrid(BuildContext context, List<Object> items) {
    final l10n = context.l10n;
    return GridView.builder(
      key: const Key('sound_picker_grid'),
      controller: _grid,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: _maxCardExtent,
        mainAxisExtent: soundPickerCardHeight,
        crossAxisSpacing: _spacing,
        mainAxisSpacing: _spacing,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => switch (items[index]) {
        final AssetUpload upload => AssetUploadCard(
          key: ObjectKey(upload),
          upload: upload,
          onRetry: () => _uploads.retry(upload),
          onDismiss: () => _uploads.dismiss(upload),
          unsupportedMessage: l10n.asset_upload_unsupported_sound,
        ),
        final AssetModel sound => AssetCardFlash(
          key: ValueKey('sound_${sound.id}'),
          flash: _flash,
          id: sound.id,
          child: _SelectionBuilder(
            selection: _selection,
            id: sound.id,
            builder: (context, selected) => SoundAssetCard(
              sound: sound,
              selected: selected,
              multiple: _multiple,
              inEvent: widget.inEventIds.contains(sound.id),
              onTap: () => _tap(sound),
            ),
          ),
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}

/// Builds a card again only when whether [id] is selected changes, so a
/// tap rebuilds the card it changes only.
class _SelectionBuilder extends StatefulWidget {
  const _SelectionBuilder({
    required this.selection,
    required this.id,
    required this.builder,
  });

  final ValueListenable<List<String>> selection;
  final String id;
  final Widget Function(BuildContext context, bool selected) builder;

  @override
  State<_SelectionBuilder> createState() => _SelectionBuilderState();
}

class _SelectionBuilderState extends State<_SelectionBuilder> {
  late bool _selected = _isSelected;

  bool get _isSelected => widget.selection.value.contains(widget.id);

  @override
  void initState() {
    super.initState();
    widget.selection.addListener(_onSelectionChanged);
  }

  @override
  void didUpdateWidget(_SelectionBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selection != widget.selection) {
      oldWidget.selection.removeListener(_onSelectionChanged);
      widget.selection.addListener(_onSelectionChanged);
    }
    _selected = _isSelected;
  }

  @override
  void dispose() {
    widget.selection.removeListener(_onSelectionChanged);
    super.dispose();
  }

  void _onSelectionChanged() {
    if (_isSelected != _selected) setState(() => _selected = _isSelected);
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _selected);
}
