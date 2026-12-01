import 'package:material_ui/material_ui.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// How the grid of an asset picker is ordered.
enum AssetSort {
  key,
  newest,
  oldest,
  edited;

  /// Orders assets this way.
  Comparator<AssetModel> get comparator => switch (this) {
    AssetSort.key => _byKey,
    AssetSort.newest => _byDate((asset) => asset.creationDate),
    AssetSort.oldest => _byDate(
      (asset) => asset.creationDate,
      newestFirst: false,
    ),
    AssetSort.edited => _byDate((asset) => asset.modificationDate),
  };

  /// By the date [dateOf] gives, an asset without one last, the same dates
  /// by key.
  static Comparator<AssetModel> _byDate(
    DateTime? Function(AssetModel asset) dateOf, {
    bool newestFirst = true,
  }) => (a, b) {
    final byDate = switch ((dateOf(a), dateOf(b))) {
      (final first?, final second?) =>
        newestFirst ? second.compareTo(first) : first.compareTo(second),
      (null, null) => 0,
      (null, _) => 1,
      (_, null) => -1,
    };
    return byDate != 0 ? byDate : _byKey(a, b);
  };

  /// By key, then name and id, like the textures page.
  static int _byKey(AssetModel a, AssetModel b) {
    final byKey = a.key.compareTo(b.key);
    if (byKey != 0) return byKey;
    final byName = a.displayName.compareTo(b.displayName);
    return byName != 0 ? byName : a.id.compareTo(b.id);
  }
}

/// The menu entries that choose the [AssetSort] of a picker, [current]
/// marked; their keys start with [keyPrefix], e.g. `sound_picker_sort_`.
List<Widget> assetSortMenuItems(
  BuildContext context, {
  required AssetSort current,
  required ValueChanged<AssetSort> onSelected,
  required String keyPrefix,
}) {
  final l10n = context.l10n;
  final colorScheme = Theme.of(context).colorScheme;
  Widget item(AssetSort sort, String label) {
    final active = sort == current;
    return MenuItemButton(
      key: Key('$keyPrefix${sort.name}'),
      onPressed: () => onSelected(sort),
      leadingIcon: Icon(
        active ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        color: active ? colorScheme.primary : null,
      ),
      child: Text(label),
    );
  }

  return [
    item(AssetSort.key, l10n.asset_textures_picker_sort_key),
    item(AssetSort.newest, l10n.sort_created_newest_first),
    item(AssetSort.oldest, l10n.sort_created_oldest_first),
    item(AssetSort.edited, l10n.asset_textures_picker_sort_edited),
  ];
}
