import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';

// Where each kind of model lives in the state and where it comes from. The
// shared model and list actions take one of these.

/// The attributes.
final attributeKind = ModelKind<AttributeModel>(
  of: (state) => state.attributes,
  withList: (state, list) => state.copyWith(attributes: list),
  api: () => ApiService().attributeApi,
  selectedOf: (state) => state.selectedAttribute,
  withSelected: (state, model) => state.copyWith(selectedAttribute: model),
  entry: NavigationEntry.attributes,
);

/// The advancements.
final advancementKind = ModelKind<AdvancementModel>(
  of: (state) => state.advancements,
  withList: (state, list) => state.copyWith(advancements: list),
  api: () => ApiService().advancementApi,
  selectedOf: (state) => state.selectedAdvancement,
  withSelected: (state, model) => state.copyWith(selectedAdvancement: model),
  entry: NavigationEntry.advancements,
);

/// The items.
final itemKind = ModelKind<ItemModel>(
  of: (state) => state.items,
  withList: (state, list) => state.copyWith(items: list),
  api: () => ApiService().itemApi,
  selectedOf: (state) => state.selectedItem,
  withSelected: (state, model) => state.copyWith(selectedItem: model),
  entry: NavigationEntry.items,
  resetSelectionState: (state) =>
      state.copyWith(selectedItemComponents: const []),
  keepLoaded: (saved, local) =>
      saved.copyWith(lore: local.lore, enchantments: local.enchantments),
);

/// The blockstates.
final blockStateKind = ModelKind<BlockStateModel>(
  of: (state) => state.blockStates,
  withList: (state, list) => state.copyWith(blockStates: list),
  api: () => ApiService().blockStateApi,
  selectedOf: (state) => state.selectedBlockState,
  withSelected: (state, model) => state.copyWith(selectedBlockState: model),
  entry: NavigationEntry.blockstates,
);

/// The fonts.
final fontKind = ModelKind<FontModel>(
  of: (state) => state.fonts,
  withList: (state, list) => state.copyWith(fonts: list),
  api: () => ApiService().fontApi,
  selectedOf: (state) => state.selectedFont,
  withSelected: (state, model) => state.copyWith(selectedFont: model),
  entry: NavigationEntry.font,
  keepLoaded: (saved, local) => saved.copyWith(chars: local.chars),
);

/// The sound events.
final soundKind = ModelKind<SoundEventModel>(
  of: (state) => state.soundEvents,
  withList: (state, list) => state.copyWith(soundEvents: list),
  api: () => ApiService().soundApi,
  selectedOf: (state) => state.selectedSoundEvent,
  withSelected: (state, model) => state.copyWith(selectedSoundEvent: model),
  entry: NavigationEntry.sound,
  keepLoaded: (saved, local) => saved.copyWith(files: local.files),
);

/// The expressions.
final expressionKind = ModelKind<ExpressionModel>(
  of: (state) => state.expressions,
  withList: (state, list) => state.copyWith(expressions: list),
  api: () => ApiService().expressionApi,
  selectedOf: (state) => state.selectedExpression,
  withSelected: (state, model) => state.copyWith(selectedExpression: model),
  entry: NavigationEntry.expression,
  // The check of the formula belongs to the selection it was made for.
  resetSelectionState: (state) => state.copyWith(expressionValidation: null),
);

/// The expression functions.
final expressionFunctionKind = ModelKind<ExpressionFunctionModel>(
  of: (state) => state.expressionFunctions,
  withList: (state, list) => state.copyWith(expressionFunctions: list),
  api: () => ApiService().expressionFunctionApi,
  selectedOf: (state) => state.selectedExpressionFunction,
  withSelected: (state, model) =>
      state.copyWith(selectedExpressionFunction: model),
  entry: NavigationEntry.function,
  // The rejection of an earlier save belongs to the selection it was for.
  resetSelectionState: (state) =>
      state.copyWith(expressionFunctionProblem: null),
);

/// Every kind of model, e.g. to clear them all when another project opens.
final List<ModelKind> allModelKinds = [
  attributeKind,
  advancementKind,
  itemKind,
  blockStateKind,
  fontKind,
  soundKind,
  expressionKind,
  expressionFunctionKind,
];
