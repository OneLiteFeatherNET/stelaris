import 'package:material_ui/material_ui.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/util/stelaris_icons.dart';

/// A page the sidebar leads to.
abstract interface class SidebarDestination {
  /// The name of the page, in the language of the app.
  String label(AppLocalizations l10n);

  /// Where the page lives; the pages nested below it share its entry.
  String get route;

  /// The icon of the entry, and the one it shows while selected.
  IconData get data;
  IconData get selected;
}

/// A page the AppBar search filters: its name titles the hint and the
/// palette's filter entry, its route is where a search from a detail goes.
abstract interface class SearchSection implements SidebarDestination {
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
  @override
  final IconData data;
  @override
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
  @override
  final IconData data;
  @override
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
enum BuildNavigationEntry implements SidebarDestination {
  generator(
    '/generator',
    StelarisIcons.anvilOutlined,
    StelarisIcons.anvil,
  );

  @override
  final String route;
  @override
  final IconData data;
  @override
  final IconData selected;

  /// Creates a new enum entry with the given value
  const BuildNavigationEntry(this.route, this.data, this.selected);

  @override
  String label(AppLocalizations l10n) => switch (this) {
    generator => l10n.navigation_generator,
  };
}

/// The entries that hold runtime data, see [NavigationEntry.isRuntime].
const Set<NavigationEntry> runtimeEntries = {
  NavigationEntry.expression,
  NavigationEntry.function,
};

/// The one of [destinations] that [location] belongs to - its own route or
/// one nested below it (e.g. `/items/detail`) - or null when none is.
T? destinationForLocation<T extends SidebarDestination>(
  Iterable<T> destinations,
  String location,
) {
  for (final destination in destinations) {
    final String route = destination.route;
    if (location == route || location.startsWith('$route/')) {
      return destination;
    }
  }
  return null;
}

/// Every page of the sidebar, of all its groups.
final List<SidebarDestination> sidebarPages = [
  ...NavigationEntry.values,
  ...AssetNavigationEntry.values,
  ...BuildNavigationEntry.values,
];

/// The section [location] belongs to, or null outside the sections.
NavigationEntry? entryForLocation(String location) =>
    destinationForLocation(NavigationEntry.values, location);

/// The asset page [location] belongs to, or null outside the asset pages.
AssetNavigationEntry? assetEntryForLocation(String location) =>
    destinationForLocation(AssetNavigationEntry.values, location);

/// The build page [location] belongs to, or null outside the build pages.
BuildNavigationEntry? buildEntryForLocation(String location) =>
    destinationForLocation(BuildNavigationEntry.values, location);

/// The page the AppBar search filters at [location]: a section or an asset
/// page, null elsewhere.
SearchSection? searchSectionForLocation(String location) =>
    entryForLocation(location) ?? assetEntryForLocation(location);
