import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/font/font_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/font/font_vm_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_card_content.dart';
import 'package:stelaris/feature/model/model_create.dart';
import 'package:stelaris/feature/model/model_notes.dart';
import 'package:stelaris/feature/model/model_page.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/feature/model/model_copy.dart';
import 'package:stelaris/util/page_navigation.dart';

/// A widget that represents the font management page.
///
/// The [FontPage] allows users to view, search, and manage fonts through a
/// [ModelPage]. It provides a dialog for creating new fonts and handles the
/// state management through Redux. Tapping a font navigates to its
/// dedicated detail route, since a font's General/FontFace/Chars tabs need
/// more room than a dialog can comfortably offer.
class FontPage extends StatelessWidget {
  const FontPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, FontViewModel>(
      vm: () => FontVmFactory(),
      onInit: (store) => store.dispatchAndWait(InitFontAction()),
      builder: (context, vm) {
        return ModelPage<FontModel>(
          entry: NavigationEntry.font,
          mapToDataModelItem: (value) => ModelCardContent(
            name: value.uiName,
            modelKey: value.key,
            projectKey: vm.projectKey,
          ),
          deleteTitle: context.l10n.dialog_font_delete_title,
          deleteWarning: context.l10n.delete_dialog_related_font,
          mapToDeleteSuccessfully: (value) =>
            context.dispatchDelete(FontRemoveAction(value)),
          models: vm.models,
          nameSelector: (model) => model.uiName,
          keySelector: (model) => model.key ?? '',
          notes: ModelNotes(
            read: (model) => model.comment,
            update: FontNotesUpdateAction.new,
          ),
          copy: ModelCopy(
            title: (l10n) => l10n.dialog_font_copy,
            relations: fontCopyRelations,
            action: FontCopyAction.new,
          ),
          projectKey: vm.projectKey,
          matchesFilter: (model, filter) => true,
          onAdd: () => openModelCreateDialog(
            context,
            NavigationEntry.font,
            vm.projectKey,
          ),
          onModelTap: (model) {
            context.dispatch(SelectFontAction(model));
            context.goToPage(detailLocation(NavigationEntry.font.route));
          },
          onRefresh: () => context.dispatchListLoad(RefreshFontAction.new),
          loadAction: InitFontAction,
          onRetry: () => context.dispatch(InitFontAction()),
          hasMore: vm.hasNextPage,
          isLoadingMore: vm.isLoadingMore,
          onLoadMore: vm.hasNextPage && !vm.isLoadingMore
              ? () => context.dispatchListLoad(LoadMoreFontsAction.new)
              : null,
        );
      },
    );
  }
}
