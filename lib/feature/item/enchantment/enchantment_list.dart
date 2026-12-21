import 'package:stelaris/feature/base/mixins/infinite_scroll_mixin.dart';

import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/item/item_enchantment_actions.dart';
import 'package:stelaris/api/state/factory/item/enchantment_view_state.dart';
import 'package:stelaris/feature/base/empty_data_widget.dart';
import 'package:stelaris/feature/item/enchantment/enchantment_item.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';

class EnchantmentList extends StatefulWidget {
  const EnchantmentList({
    required this.view,
    required this.selectedEnchantmentMap,
    super.key,
  });

  final EnchantmentView view;
  final Map<String, ItemEnchantmentDto> selectedEnchantmentMap;

  @override
  State<EnchantmentList> createState() => _EnchantmentListState();
}

class _EnchantmentListState extends State<EnchantmentList>
    with InfiniteScrollMixin<EnchantmentList> {
  @override
  Widget build(BuildContext context) {
    if (!widget.view.hasEnchantments) {
      return EmptyDataWidget(header: context.l10n.empty_data_no_enchantments);
    }

    return Scrollbar(
      controller: scrollController,
      child: ListView.builder(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: widget.view.activeEnchantments.length,
        itemBuilder: (context, index) {
          final enchantment = widget.view[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: EnchantmentItem(
              dto: widget.view.selectedEnchantmentMap[enchantment.key]!,
              enchantment: enchantment,
            ),
          );
        },
      ),
    );
  }

  @override
  bool canLoadMore() {
    final enchantments = widget.view.selected.enchantments;
    return enchantments.hasNextPage;
  }

  @override
  bool isLoadingMore() => widget.view.isLoadingMore;

  @override
  int loadedItemCount() => widget.view.selected.enchantments.items.length;

  @override
  void onLoadMore() {
    context.dispatchListLoad(ItemEnchantmentLoadMoreAction.new);
  }
}
