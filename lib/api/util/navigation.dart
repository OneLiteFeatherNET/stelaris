import 'package:material_ui/material_ui.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/util/stelaris_icons.dart';

/// A page the AppBar search filters: its name titles the hint and the
/// palette's filter entry, its route is where a search from a detail goes.
abstract interface class SearchSection {
  /// The name of the page, in the language of the app.
  String label(AppLocalizations l10n);
  String get route;

  /// Whether the AppBar offers sorting and filters here; the asset pages
  /// only search.
  bool get sortable;
}

/// The enum class contains all relevant item for the navigation widget.
enum NavigationEntry implements SearchSection {
  attributes(
    '/attributes',
    StelarisIcons.heartOutlined,
    StelarisIcons.heart,
  ),
  items(
    '/items',
    StelarisIcons.pickaxeOutlined,
    StelarisIcons.pickaxe,
  ),
  advancements(
    '/advancements',
    StelarisIcons.advancementOutlined,
    StelarisIcons.advancement,
  ),
  font('/fonts', StelarisIcons.lettersOutlined, StelarisIcons.letters),
  sound(
    '/sound',
    StelarisIcons.noteBlockOutlined,
    StelarisIcons.noteBlock,
  ),
  blockstates(
    '/blockstates',
    StelarisIcons.grassBlockOutlined,
    StelarisIcons.grassBlock,
  ),
  expression(
    '/expression',
    Icons.functions_outlined,
    Icons.functions,
  ),
  function(
    '/expression-function',
    Icons.data_object_outlined,
    Icons.data_object,
  );

  @override
  final String route;
  final IconData data;
  final IconData selected;

  /// Creates a new enum entry with the given value
  const NavigationEntry(this.route, this.data, this.selected);

  @override
  String label(AppLocalizations l10n) => switch (this) {
    attributes => l10n.navigation_attributes,
    items => l10n.navigation_items,
    advancements => l10n.navigation_advancements,
    font => l10n.navigation_fonts,
    sound => l10n.navigation_sound,
    blockstates => l10n.navigation_blockstates,
    expression => l10n.navigation_expressions,
    function => l10n.navigation_functions,
  };

  /// Whether the entry holds runtime data rather than resource-pack content.
  /// The sidebar lists these in their own group below the sections.
  bool get isRuntime => runtimeEntries.contains(this);

  @override
  bool get sortable => true;
}

/// The enum class contains the project asset pages, listed under the "Assets"
/// heading of the sidebar. Kept apart from [NavigationEntry]: that enum
/// drives the model sections' create, search, save and refresh, which assets
/// lack.
enum AssetNavigationEntry implements SearchSection {
  models(
    '/assets/models',
    Icons.view_in_ar_outlined,
    Icons.view_in_ar,
  ),
  textures(
    '/assets/textures',
    Icons.texture_outlined,
    Icons.texture,
  );

  @override
  final String route;
  final IconData data;
  final IconData selected;

  /// Creates a new enum entry with the given value
  const AssetNavigationEntry(this.route, this.data, this.selected);

  @override
  String label(AppLocalizations l10n) => switch (this) {
    models => l10n.navigation_models,
    textures => l10n.navigation_textures,
  };

  @override
  bool get sortable => false;
}

/// The enum class contains the build pages, listed under the "Build" heading
/// of the sidebar, below the runtime entries.
enum BuildNavigationEntry {
  generator(
    '/generator',
    StelarisIcons.anvilOutlined,
    StelarisIcons.anvil,
  );

  final String route;
  final IconData data;
  final IconData selected;

  /// Creates a new enum entry with the given value
  const BuildNavigationEntry(this.route, this.data, this.selected);

  /// The name of the page, in the language of the app.
  String label(AppLocalizations l10n) => switch (this) {
    generator => l10n.navigation_generator,
  };
}

/// The entries that hold runtime data, see [NavigationEntry.isRuntime].
const Set<NavigationEntry> runtimeEntries = {
  NavigationEntry.expression,
  NavigationEntry.function,
};

/// The section [location] belongs to — its own route or one nested below
/// it (e.g. `/items/detail`) — or null outside the sections.
NavigationEntry? entryForLocation(String location) {
  for (final entry in NavigationEntry.values) {
    if (location == entry.route || location.startsWith('${entry.route}/')) {
      return entry;
    }
  }
  return null;
}

/// The asset page [location] belongs to, or null outside the asset pages.
AssetNavigationEntry? assetEntryForLocation(String location) {
  for (final entry in AssetNavigationEntry.values) {
    if (location == entry.route || location.startsWith('${entry.route}/')) {
      return entry;
    }
  }
  return null;
}

/// The build page [location] belongs to, or null outside the build pages.
BuildNavigationEntry? buildEntryForLocation(String location) {
  for (final entry in BuildNavigationEntry.values) {
    if (location == entry.route || location.startsWith('${entry.route}/')) {
      return entry;
    }
  }
  return null;
}

/// The page the AppBar search filters at [location]: a section or an asset
/// page, null elsewhere.
SearchSection? searchSectionForLocation(String location) =>
    entryForLocation(location) ?? assetEntryForLocation(location);
