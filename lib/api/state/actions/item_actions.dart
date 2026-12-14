import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris_models/stelaris_models.dart';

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
