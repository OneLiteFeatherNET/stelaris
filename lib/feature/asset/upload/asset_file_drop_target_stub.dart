import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';

/// Outside the web build files can't be dropped, so nothing is ever dragged.
class AssetFileDropTarget extends StatelessWidget {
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
  Widget build(BuildContext context) => builder(context, false);
}
