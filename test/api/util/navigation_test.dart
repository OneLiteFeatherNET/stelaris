import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/util/stelaris_icons.dart';

void main() {
  test('matches a section route exactly', () {
    expect(entryForLocation('/items'), NavigationEntry.items);
  });

  test('matches nested routes of a section', () {
    expect(entryForLocation('/items/detail'), NavigationEntry.items);
    expect(entryForLocation('/fonts/detail'), NavigationEntry.font);
  });

  test('does not match a mere prefix of another word', () {
    expect(entryForLocation('/itemsfoo'), isNull);
  });

  test('matches the textures page apart from the models page', () {
    expect(
      assetEntryForLocation('/assets/textures'),
      AssetNavigationEntry.textures,
    );
    expect(assetEntryForLocation('/assets/models'), AssetNavigationEntry.models);
  });

  test('finds the search section of list and asset pages', () {
    expect(
      searchSectionForLocation('/assets/textures'),
      AssetNavigationEntry.textures,
    );
    expect(searchSectionForLocation('/items/detail'), NavigationEntry.items);
    expect(searchSectionForLocation('/generator'), isNull);
  });

  test('returns null outside the sections', () {
    expect(entryForLocation('/projects'), isNull);
  });

  test('tells a section apart from one whose route starts with its own', () {
    expect(
      entryForLocation('/expression-function/detail'),
      NavigationEntry.function,
    );
    expect(entryForLocation('/expression/detail'), NavigationEntry.expression);
  });

  test('finds a page among destinations of different kinds', () {
    final List<SidebarDestination> destinations = [
      ...NavigationEntry.values,
      ...AssetNavigationEntry.values,
      ...BuildNavigationEntry.values,
    ];
    expect(
      destinationForLocation(destinations, '/assets/models'),
      AssetNavigationEntry.models,
    );
    expect(
      destinationForLocation(destinations, '/generator'),
      BuildNavigationEntry.generator,
    );
    expect(destinationForLocation(destinations, '/projects'), isNull);
  });

  group('icons', () {
    test('each section has distinct outline and filled icons', () {
      for (final entry in NavigationEntry.values) {
        expect(entry.data, isNot(entry.selected), reason: entry.name);
      }
    });

    test('no two sections share an icon', () {
      final icons = [
        for (final entry in NavigationEntry.values) ...[
          entry.data,
          entry.selected,
        ],
      ];
      expect(icons.toSet(), hasLength(icons.length));
    });

    test('all icons come from the StelarisIcons font', () {
      // Expressions and functions have no glyph in that font yet, so they
      // use Material's icons.
      for (final entry in NavigationEntry.values.where(
        (entry) =>
            entry != NavigationEntry.expression &&
            entry != NavigationEntry.function,
      )) {
        expect(entry.data.fontFamily, 'StelarisIcons', reason: entry.name);
        expect(entry.selected.fontFamily, 'StelarisIcons', reason: entry.name);
      }
    });

    test('expressions use the Material function icon', () {
      expect(NavigationEntry.expression.data, Icons.functions_outlined);
      expect(NavigationEntry.expression.selected, Icons.functions);
    });

    test('functions use the Material data object icon', () {
      expect(NavigationEntry.function.data, Icons.data_object_outlined);
      expect(NavigationEntry.function.selected, Icons.data_object);
    });

    test('blockstates use the grass block icon', () {
      expect(
        NavigationEntry.blockstates.data,
        StelarisIcons.grassBlockOutlined,
      );
      expect(NavigationEntry.blockstates.selected, StelarisIcons.grassBlock);
    });

    test('the generator uses the anvil icon', () {
      expect(BuildNavigationEntry.generator.data, StelarisIcons.anvilOutlined);
      expect(BuildNavigationEntry.generator.selected, StelarisIcons.anvil);
    });
  });
}
