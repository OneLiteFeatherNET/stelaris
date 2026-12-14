import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/state/factory/sound/sound_vm_state.dart';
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
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// A widget that represents the sound event management page.
///
/// The [SoundPage] allows users to view, search, and manage sound events
/// through a [ModelPage]. It provides a dialog for creating new sound
/// events and handles the state management through Redux. Tapping a sound
/// event navigates to its dedicated detail route, since its General/Entries
/// tabs need more room than a dialog can comfortably offer.
class SoundPage extends StatelessWidget {
  const SoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, SoundViewModel>(
      vm: () => SoundVmFactory(),
      onInit: (store) => store.dispatchAndWait(InitListAction(soundKind)),
      builder: (context, vm) {
        return ModelPage<SoundEventModel>(
          entry: NavigationEntry.sound,
          mapToDataModelItem: (value) => ModelCardContent(
            name: value.uiName,
            modelKey: value.key,
            projectKey: vm.projectKey,
          ),
          deleteTitle: context.l10n.dialog_sound_delete_title,
          deleteWarning: context.l10n.delete_dialog_related_sound,
          mapToDeleteSuccessfully: (value) =>
            context.dispatchDelete(RemoveModelAction(soundKind, value)),
          models: vm.models,
          nameSelector: (model) => model.uiName,
          keySelector: (model) => model.key ?? '',
          notes: ModelNotes(
            read: (model) => model.comment,
            update: (model, notes) =>
                ModelNotesUpdateAction(soundKind, model, notes),
          ),
          copy: ModelCopy(
            title: (l10n) => l10n.dialog_sound_copy,
            relations: soundCopyRelations,
            action: (source, result) =>
                CopyModelsAction(soundKind, source, result),
          ),
          projectKey: vm.projectKey,
          matchesFilter: (model, filter) => true,
          onAdd: () => openModelCreateDialog(
            context,
            NavigationEntry.sound,
            vm.projectKey,
          ),
          onModelTap: (model) {
            context.dispatch(SelectModelAction(soundKind, model));
            context.goToPage(detailLocation(NavigationEntry.sound.route));
          },
          onRefresh: () =>
              context.dispatchListLoad(() => RefreshListAction(soundKind)),
          loadAction: InitListAction<SoundEventModel>,
          onRetry: () => context.dispatch(InitListAction(soundKind)),
          hasMore: vm.hasNextPage,
          isLoadingMore: vm.isLoadingMore,
          onLoadMore: vm.hasNextPage && !vm.isLoadingMore
              ? () => context.dispatchListLoad(
                  () => LoadMoreListAction(soundKind),
                )
              : null,
        );
      },
    );
  }
}
