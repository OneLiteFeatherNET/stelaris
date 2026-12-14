import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Selects [model] for its detail page and drops the font section's
/// pending edits.
class SelectFontAction extends SelectModelAction<FontModel> {
  SelectFontAction(FontModel model) : super(fontKind, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectedFont extends RemoveSelectModelAction<FontModel> {
  RemoveSelectedFont() : super(fontKind);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [FontDatabaseUpdate].
class UpdateFontAction extends UpdateModelAction<FontModel> {
  UpdateFontAction(FontModel newEntry) : super(fontKind, newEntry);
}

/// Refetches the first page of the fonts and replaces what was loaded.
class RefreshFontAction extends RefreshListAction<FontModel> {
  RefreshFontAction() : super(fontKind);
}

/// Loads the first page of the fonts when none is loaded.
class InitFontAction extends InitListAction<FontModel> {
  InitFontAction() : super(fontKind);
}

/// Appends the next page of the fonts. While it loads,
/// `isWaiting(LoadMoreFontsAction)` is true.
class LoadMoreFontsAction extends LoadMoreListAction<FontModel> {
  LoadMoreFontsAction() : super(fontKind);
}

/// Creates [model] in the backend and selects it.
class FontAddAction extends AddModelAction<FontModel> {
  FontAddAction(FontModel model) : super(fontKind, model);
}

/// Copies [source] as described by [result].
class FontCopyAction extends CopyModelsAction<FontModel> {
  FontCopyAction(FontModel source, CopyModelResult result)
    : super(fontKind, source, result);
}

/// Deletes [model] in the backend and drops it from the list.
class FontRemoveAction extends RemoveModelAction<FontModel> {
  FontRemoveAction(FontModel model) : super(fontKind, model);
}

/// Saves the selection in the backend.
class FontDatabaseUpdate extends ModelDatabaseUpdate<FontModel> {
  FontDatabaseUpdate() : super(fontKind);
}

/// Saves new [notes] for [model] straight from the overview.
class FontNotesUpdateAction extends ModelNotesUpdateAction<FontModel> {
  FontNotesUpdateAction(FontModel model, String? notes)
    : super(fontKind, model, notes);
}

/// Drops the deleted texture [textureAssetId] from the fonts in the store,
/// as the backend did.
class TextureRemovedFromFontsAction extends ReduxAction<AppState> {
  TextureRemovedFromFontsAction(this.textureAssetId);

  final String textureAssetId;

  FontModel _without(FontModel font) => font.textureAssetId == textureAssetId
      ? font.copyWith(textureAssetId: null)
      : font;

  @override
  AppState reduce() {
    final selected = state.selectedFont;
    return state.copyWith(
      fonts: state.fonts.copyWith(
        items: state.fonts.items.map(_without).toList(),
      ),
      selectedFont: selected == null ? null : _without(selected),
    );
  }
}
