import 'package:stelaris_models/stelaris_models.dart';

import '../../../support/list_actions.dart';

import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/model_kinds.dart';

void main() {
  listActionTests<AdvancementModel>(
    model: (id, {projectId}) =>
        AdvancementModel(uiName: id, id: id, projectId: projectId),
    listOf: (state) => state.advancements,
    withList: (state, list) => state.copyWith(advancements: list),
    isLoadingMore: (store) =>
        store.isWaiting(LoadMoreListAction<AdvancementModel>),
    selectedOf: (state) => state.selectedAdvancement,
    withSelected: (state, model) => state.copyWith(selectedAdvancement: model),
    init: () => InitListAction(advancementKind),
    loadMore: () => LoadMoreListAction(advancementKind),
    refresh: () => RefreshListAction(advancementKind),
    add: (model) => AddModelAction(advancementKind, model),
    remove: (model) => RemoveModelAction(advancementKind, model),
    copy: (source, result) => CopyModelsAction(advancementKind, source, result),
  );
}
