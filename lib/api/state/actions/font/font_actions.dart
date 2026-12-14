import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/util/copy_model_result.dart';
import 'package:stelaris_models/stelaris_models.dart';

final _fonts = ModelKind<FontModel>(
  of: (state) => state.fonts,
  withList: (state, list) => state.copyWith(fonts: list),
  api: () => ApiService().fontApi,
  selectedOf: (state) => state.selectedFont,
  withSelected: (state, model) => state.copyWith(selectedFont: model),
  entry: NavigationEntry.font,
  keepLoaded: (saved, local) => saved.copyWith(chars: local.chars),
);

/// Selects [model] for its detail page and drops the font section's
/// pending edits.
class SelectFontAction extends SelectModelAction<FontModel> {
  SelectFontAction(FontModel model) : super(_fonts, model);
}

/// Clears the selection when the detail page is left.
class RemoveSelectedFont extends RemoveSelectModelAction<FontModel> {
  RemoveSelectedFont() : super(_fonts);
}

/// Stages [newEntry] as the selection. The header's save sends it to the
/// backend through [FontDatabaseUpdate].
class UpdateFontAction extends UpdateModelAction<FontModel> {
  UpdateFontAction(FontModel newEntry) : super(_fonts, newEntry);
}

/// Refetches the first page of the fonts and replaces what was loaded.
class RefreshFontAction extends RefreshListAction<FontModel> {
  RefreshFontAction() : super(_fonts);
}

/// Loads the first page of the fonts when none is loaded.
class InitFontAction extends InitListAction<FontModel> {
  InitFontAction() : super(_fonts);
}

/// Appends the next page of the fonts. While it loads,
/// `isWaiting(LoadMoreFontsAction)` is true.
class LoadMoreFontsAction extends LoadMoreListAction<FontModel> {
  LoadMoreFontsAction() : super(_fonts);
}

/// Creates [model] in the backend and selects it.
class FontAddAction extends AddModelAction<FontModel> {
  FontAddAction(FontModel model) : super(_fonts, model);
}

/// Copies [source] as described by [result].
class FontCopyAction extends CopyModelsAction<FontModel> {
  FontCopyAction(FontModel source, CopyModelResult result)
    : super(_fonts, source, result);
}

/// Deletes [model] in the backend and drops it from the list.
class FontRemoveAction extends RemoveModelAction<FontModel> {
  FontRemoveAction(FontModel model) : super(_fonts, model);
}

/// Saves the selection in the backend.
class FontDatabaseUpdate extends ModelDatabaseUpdate<FontModel> {
  FontDatabaseUpdate() : super(_fonts);
}

/// Saves new [notes] for [model] straight from the overview.
class FontNotesUpdateAction extends ModelNotesUpdateAction<FontModel> {
  FontNotesUpdateAction(FontModel model, String? notes)
    : super(_fonts, model, notes);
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
