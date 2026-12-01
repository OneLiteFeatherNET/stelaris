import 'dart:js_interop';

import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/asset/picker/pick_asset_file_web.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:web/web.dart' as web;

/// Takes a file dropped anywhere on the page while it is shown, which suits
/// a dialog: the page behind it can't take the file anyway.
///
/// [builder] learns whether a file is dragged over the page, to highlight
/// where it goes. [onDrop] gets the first file while it is still being read,
/// [onDropAll] all of them. A
/// disabled target still keeps the browser from opening the dropped file.
class AssetFileDropTarget extends StatefulWidget {
  const AssetFileDropTarget({
    required this.builder,
    this.onDrop,
    this.onDropAll,
    this.enabled = true,
    this.acceptsType,
    this.onRejectingChanged,
    super.key,
  });

  /// Gets the first dropped file while it is still being read.
  final ValueChanged<Future<PickedAssetFile>>? onDrop;

  /// Gets every dropped file, each read only when asked to.
  final ValueChanged<List<PendingAssetFile>>? onDropAll;
  final Widget Function(BuildContext context, bool dragging) builder;
  final bool enabled;

  /// Whether a dragged file of this MIME type can be taken. The browser
  /// tells the type, not the name, while dragging, and not for every file.
  final bool Function(String mimeType)? acceptsType;

  /// Learns whether every dragged file has a type [acceptsType] turns down,
  /// e.g. to say so before the drop.
  final ValueChanged<bool>? onRejectingChanged;

  @override
  State<AssetFileDropTarget> createState() => _AssetFileDropTargetState();
}

class _AssetFileDropTargetState extends State<AssetFileDropTarget> {
  /// Enters minus leaves: the events come for every element the drag
  /// crosses, so only the balance tells whether it is still over the page.
  int _depth = 0;

  late final JSFunction _onEnter = _onDragEnter.toJS;
  late final JSFunction _onOver = _onDragOver.toJS;
  late final JSFunction _onLeave = _onDragLeave.toJS;
  late final JSFunction _onDropped = _onDrop.toJS;

  @override
  void initState() {
    super.initState();
    web.window
      ..addEventListener('dragenter', _onEnter)
      ..addEventListener('dragover', _onOver)
      ..addEventListener('dragleave', _onLeave)
      ..addEventListener('drop', _onDropped);
  }

  @override
  void dispose() {
    web.window
      ..removeEventListener('dragenter', _onEnter)
      ..removeEventListener('dragover', _onOver)
      ..removeEventListener('dragleave', _onLeave)
      ..removeEventListener('drop', _onDropped);
    super.dispose();
  }

  static bool _carriesFiles(web.DragEvent event) =>
      event.dataTransfer?.types.toDart.any((type) => type.toDart == 'Files') ??
      false;

  void _setDepth(int depth) {
    if (mounted && depth != _depth) setState(() => _depth = depth);
    if (depth == 0) _setRejecting(false);
  }

  bool _rejecting = false;

  void _setRejecting(bool rejecting) {
    if (rejecting == _rejecting) return;
    _rejecting = rejecting;
    widget.onRejectingChanged?.call(rejecting);
  }

  /// Whether every dragged file has a known type [AssetFileDropTarget.
  /// acceptsType] turns down; an unknown type might still be fine.
  bool _rejects(web.DragEvent event) {
    final accepts = widget.acceptsType;
    final items = event.dataTransfer?.items;
    if (accepts == null || items == null) return false;
    final types = [
      for (var i = 0; i < items.length; i++)
        if (items[i] case final item when item.kind == 'file') item.type,
    ];
    return types.isNotEmpty &&
        types.every((type) => type.isNotEmpty && !accepts(type));
  }

  void _onDragEnter(web.DragEvent event) {
    if (!_carriesFiles(event)) return;
    event.preventDefault();
    _setDepth(_depth + 1);
    if (widget.enabled) _setRejecting(_rejects(event));
  }

  void _onDragOver(web.DragEvent event) {
    if (!_carriesFiles(event)) return;
    // Without this the browser doesn't fire a drop.
    event.preventDefault();
    event.dataTransfer?.dropEffect = widget.enabled ? 'copy' : 'none';
  }

  void _onDragLeave(web.DragEvent event) {
    if (!_carriesFiles(event)) return;
    _setDepth(_depth > 0 ? _depth - 1 : 0);
  }

  void _onDrop(web.DragEvent event) {
    if (!_carriesFiles(event)) return;
    // Otherwise the browser leaves the app to open the file.
    event.preventDefault();
    _setDepth(0);
    if (!widget.enabled) return;
    final files = event.dataTransfer?.files;
    if (widget.onDropAll case final onDropAll?) {
      final pending = pendingAssetFiles(files);
      if (pending.isNotEmpty) onDropAll(pending);
    }
    final file = files?.item(0);
    if (file != null) widget.onDrop?.call(readAssetFile(file));
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, widget.enabled && _depth > 0);
}
