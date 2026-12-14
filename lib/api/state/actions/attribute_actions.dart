import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Selects [model] for its detail page and drops the attribute section's
/// pending edits.
class SelectAttributeAction extends SelectModelAction<AttributeModel> {
  SelectAttributeAction(AttributeModel model) : super(attributeKind, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectAttributeAction
    extends RemoveSelectModelAction<AttributeModel> {
  RemoveSelectAttributeAction() : super(attributeKind);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [AttributeDatabaseUpdate].
class UpdateAttributeAction extends UpdateModelAction<AttributeModel> {
  UpdateAttributeAction(AttributeModel newEntry)
    : super(attributeKind, newEntry);
}

/// Refetches the first page of the attributes and replaces what was loaded.
class RefreshAttributeAction extends RefreshListAction<AttributeModel> {
  RefreshAttributeAction() : super(attributeKind);
}

/// Loads the first page of the attributes when none is loaded.
class InitAttributeAction extends InitListAction<AttributeModel> {
  InitAttributeAction() : super(attributeKind);
}

/// Appends the next page of the attributes. While it loads,
/// `isWaiting(LoadMoreAttributesAction)` is true.
class LoadMoreAttributesAction extends LoadMoreListAction<AttributeModel> {
  LoadMoreAttributesAction() : super(attributeKind);
}

/// Creates [model] in the backend and selects it.
class AttributeAddAction extends AddModelAction<AttributeModel> {
  AttributeAddAction(AttributeModel model) : super(attributeKind, model);
}

/// Copies [source] as described by [result].
class AttributeCopyAction extends CopyModelsAction<AttributeModel> {
  AttributeCopyAction(AttributeModel source, CopyModelResult result)
    : super(attributeKind, source, result);
}

/// Deletes [model] in the backend and drops it from the list.
class AttributeRemoveAction extends RemoveModelAction<AttributeModel> {
  AttributeRemoveAction(AttributeModel model) : super(attributeKind, model);
}

/// Saves the selection in the backend.
class AttributeDatabaseUpdate extends ModelDatabaseUpdate<AttributeModel> {
  AttributeDatabaseUpdate() : super(attributeKind);
}

/// Saves new [notes] for [model] straight from the overview.
class AttributeNotesUpdateAction
    extends ModelNotesUpdateAction<AttributeModel> {
  AttributeNotesUpdateAction(AttributeModel model, String? notes)
    : super(attributeKind, model, notes);
}
