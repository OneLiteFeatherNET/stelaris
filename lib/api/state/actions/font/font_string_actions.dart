import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/state/actions/paginated_loading.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/app_state.dart';

/// Loads the chars of the selected font: the first page when none is loaded,
/// and the next page otherwise. The chars tab dispatches it when it opens.
/// A failed load doesn't throw, see [ReportsListLoadFailure].
class FontCharFetchAction extends ReduxAction<AppState>
    with ReportsListLoadFailure {
  @override
  Future<AppState?> reduce() async {
    if (state.selectedFont == null) return null;
    final FontModel selected = state.selectedFont!;

    if (selected.chars.hasItems && selected.chars.hasNextPage) {
      await dispatchAndWait(FontCharLoadMoreAction());
      return null;
    }

    final PaginatedResult<FontStringDTO> result = await ApiService().fontApi
        .getChars(selected.id!, page: 1, size: selected.chars.requestSize);
    return state.copyWith(selectedFont: selected.copyWith(chars: result));
  }
}

/// Appends the next page of chars to the selected font, if there is one.
///
/// While it loads, `isWaiting(FontCharLoadMoreAction)` is true, and another
/// one dispatched meanwhile is dropped. A failed load doesn't throw, see
/// [ReportsListLoadFailure].
class FontCharLoadMoreAction extends ReduxAction<AppState>
    with NonReentrant, ReportsListLoadFailure {
  @override
  Future<AppState?> reduce() async {
    final FontModel? selected = state.selectedFont;
    if (selected == null) return null;

    final current = selected.chars;
    if (!current.hasItems || !current.hasNextPage) return null;

    final next = await ApiService().fontApi.getChars(
      selected.id!,
      page: current.currentPage + 1,
      size: current.requestSize,
    );

    // Another font was selected, or the chars of this one changed, while
    // the page loaded, so the page no longer continues them.
    final font = state.selectedFont;
    if (font == null ||
        font.id != selected.id ||
        !identical(font.chars, current)) {
      return null;
    }

    // Built on the current font, so form edits made while the page loaded
    // are kept.
    return state.copyWith(
      selectedFont: font.copyWith(
        chars: current.append(next, idOf: (char) => char.id),
      ),
    );
  }
}

class FontStringAddAction extends ReduxAction<AppState> {
  final FontStringDTO dto;

  FontStringAddAction(this.dto);

  @override
  Future<AppState?> reduce() async {
    if (state.selectedFont == null) return null;
    final selected = state.selectedFont!;

    final api = ApiService().fontApi;
    final added = await api.addFontEntry(selected.id!, dto);

    final updated = selected.copyWith(chars: selected.chars.adding(added));

    return state.copyWith(selectedFont: updated);
  }
}

class FontStringEditAction extends ReduxAction<AppState> {
  final FontStringDTO dto;

  FontStringEditAction(this.dto);

  @override
  Future<AppState?> reduce() async {
    if (state.selectedFont == null) return null;
    final selected = state.selectedFont!;

    final savedModel = await ApiService().fontApi.updateFontEntry(
      selected.id!,
      dto,
    );

    final updatedItems = state.selectedFont!.chars.items.map((char) {
      return char.id == savedModel.id ? savedModel : char;
    }).toList();

    final newSelectedFont = selected.copyWith(
      chars: selected.chars.copyWith(items: updatedItems),
    );

    return state.copyWith(selectedFont: newSelectedFont);
  }
}

class FontStringDelete extends ReduxAction<AppState> {
  final String id;
  final FontStringDTO dto;

  FontStringDelete(this.id, this.dto);

  @override
  Future<AppState?> reduce() async {
    if (state.selectedFont == null) return null;
    final selected = state.selectedFont!;

    final removed = await ApiService().fontApi.deleteFontEntry(id, dto);
    final reloadedPage = await reloadLastPage(
      selected.chars,
      (page, size) =>
          ApiService().fontApi.getChars(selected.id!, page: page, size: size),
    );

    // Built on the font as it is now, so form edits made while the char was
    // deleted are kept. Another font selected meanwhile is left alone
    final current = state.selectedFont;
    if (current == null || current.id != selected.id) return null;

    final remaining = current.chars.removingWhere(
      (char) => char.id == removed.id,
    );
    final updated = current.copyWith(
      chars: reloadedPage == null
          ? remaining
          : remaining.refilled(reloadedPage, idOf: (char) => char.id),
    );

    return state.copyWith(selectedFont: updated);
  }
}
