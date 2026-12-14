import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

final _items = ModelKind<ItemModel>(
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

/// Selects [model] for its detail page and drops the item section's
/// pending edits.
class SelectedItemAction extends SelectModelAction<ItemModel> {
  SelectedItemAction(ItemModel model) : super(_items, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectItemAction extends RemoveSelectModelAction<ItemModel> {
  RemoveSelectItemAction() : super(_items);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [ItemDatabaseUpdate].
class UpdateItemAction extends UpdateModelAction<ItemModel> {
  UpdateItemAction(ItemModel newEntry) : super(_items, newEntry);
}

/// Refetches the first page of the items and replaces what was loaded.
class RefreshItemAction extends RefreshListAction<ItemModel> {
  RefreshItemAction() : super(_items);
}

/// Loads the first page of the items when none is loaded.
class InitItemAction extends InitListAction<ItemModel> {
  InitItemAction() : super(_items);
}

/// Appends the next page of the items. While it loads,
/// `isWaiting(LoadMoreItemsAction)` is true.
class LoadMoreItemsAction extends LoadMoreListAction<ItemModel> {
  LoadMoreItemsAction() : super(_items);
}

/// Creates [model] in the backend and selects it.
class ItemAddAction extends AddModelAction<ItemModel> {
  ItemAddAction(ItemModel model) : super(_items, model);
}

/// Copies [source] as described by [result].
class ItemCopyAction extends CopyModelsAction<ItemModel> {
  ItemCopyAction(ItemModel source, CopyModelResult result)
    : super(_items, source, result);
}

/// Deletes [model] in the backend and drops it from the list.
class ItemRemoveAction extends RemoveModelAction<ItemModel> {
  ItemRemoveAction(ItemModel model) : super(_items, model);
}

/// Saves the selection in the backend.
class ItemDatabaseUpdate extends ModelDatabaseUpdate<ItemModel> {
  ItemDatabaseUpdate() : super(_items);
}

/// Saves new [notes] for [model] straight from the overview.
class ItemNotesUpdateAction extends ModelNotesUpdateAction<ItemModel> {
  ItemNotesUpdateAction(ItemModel model, String? notes)
    : super(_items, model, notes);
}

/// Saves [group] as the selected item's enchantment group right away, like
/// the enchantments it decides. A new group resets the enchantments to an
/// empty list. The selection only changes once the backend accepted it, so
/// a failed save leaves the old group in place.
class ItemGroupUpdateAction extends ReduxAction<AppState> with NonReentrant {
  final EnchantmentGroup group;

  ItemGroupUpdateAction(this.group);

  @override
  Future<AppState?> reduce() async {
    final ItemModel? selected = state.selectedItem;
    if (selected == null) return null;
    final ItemModel response = await ApiService().itemApi.update(
      selected.copyWith(groupName: group),
    );
    // Read after the await: the lore may have changed meanwhile, and another
    // item may have been selected.
    final current = state.selectedItem;
    return state.copyWith(
      items: state.items.replacingWhere(
        (item) => item.id == response.id,
        response,
      ),
      selectedItem: current?.id == response.id
          ? response.copyWith(
              lore: current!.lore,
              enchantments: ItemModel.defaultEnchantments,
            )
          : current,
    );
  }
}
