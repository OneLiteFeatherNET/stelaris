import 'package:async_redux/async_redux.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/expression/expression_function_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/feature/model/model_delete.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/page_navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';

/// How the palette deletes one kind of model: the same title, warning and
/// remove action the kind's pages pass to their delete dialog.
///
/// Where the kind lives, its selection and its remove action come from
/// [kind], so they cannot drift from what the rest of the app uses.
@immutable
class DeleteSpec<E extends ProjectContent<E>> {
  const DeleteSpec({
    required this.kind,
    required this.title,
    required this.key,
    required this.name,
    this.warning,
    this._removeAction,
  });

  final ModelKind<E> kind;
  final String Function(AppLocalizations l10n) title;
  final String Function(AppLocalizations l10n)? warning;

  /// Set only for a kind that is not removed by [RemoveModelAction].
  final ReduxAction<AppState> Function(E model)? _removeAction;

  NavigationEntry get entry => kind.entry;

  /// The kind's selection, i.e. what its detail page shows.
  E? selected(AppState state) => kind.selectedOf(state);

  ReduxAction<AppState> removeAction(E model) =>
      _removeAction?.call(model) ?? RemoveModelAction(kind, model);

  final String? Function(E model) key;

  /// What the confirmation asks the user to type.
  final String Function(E model) name;

  /// Confirms and deletes [model] through the shared flow. On [model]'s own
  /// detail page the flow ends on the list, as the page's button does.
  Future<bool> delete(BuildContext context, E model) {
    final AppState state = StoreProvider.state<AppState>(
      context,
      notify: false,
    );
    final AppLocalizations l10n = context.l10n;
    final bool onOwnDetail =
        isDetailLocation(entry.route, context.shownPageLocation) &&
        selected(state)?.id == model.id;
    return confirmAndDeleteModel<E>(
      context,
      entry: entry,
      title: title(l10n),
      warning: warning?.call(l10n),
      name: name(model),
      namespacedKey: '${state.selectedProject?.key ?? ''}:${key(model) ?? ''}',
      model: model,
      removeAction: removeAction,
      returnToList: onOwnDetail,
    );
  }
}

final DeleteSpec<ItemModel> itemDelete = DeleteSpec<ItemModel>(
  kind: itemKind,
  title: (l10n) => l10n.dialog_item_delete_title,
  warning: (l10n) => l10n.delete_dialog_related_item,
  key: (model) => model.key,
  name: (model) => model.uiName,
);

final DeleteSpec<FontModel> fontDelete = DeleteSpec<FontModel>(
  kind: fontKind,
  title: (l10n) => l10n.dialog_font_delete_title,
  warning: (l10n) => l10n.delete_dialog_related_font,
  key: (model) => model.key,
  name: (model) => model.uiName,
);

final DeleteSpec<SoundEventModel> soundDelete = DeleteSpec<SoundEventModel>(
  kind: soundKind,
  title: (l10n) => l10n.dialog_sound_delete_title,
  warning: (l10n) => l10n.delete_dialog_related_sound,
  key: (model) => model.key,
  name: (model) => model.uiName,
);

final DeleteSpec<ExpressionModel> expressionDelete =
    DeleteSpec<ExpressionModel>(
      kind: expressionKind,
      title: (l10n) => l10n.dialog_expression_delete_title,
      key: (model) => null,
      name: (model) => model.uiName,
    );

final DeleteSpec<ExpressionFunctionModel> expressionFunctionDelete =
    DeleteSpec<ExpressionFunctionModel>(
      kind: expressionFunctionKind,
      title: (l10n) => l10n.dialog_expression_function_delete_title,
      removeAction: ExpressionFunctionRemoveAction.new,
      key: (model) => null,
      name: (model) => model.uiName,
    );

final DeleteSpec<AdvancementModel> advancementDelete =
    DeleteSpec<AdvancementModel>(
      kind: advancementKind,
      title: (l10n) => l10n.dialog_advancement_delete_title,
      key: (model) => model.key,
      name: (model) => model.uiName,
    );

final DeleteSpec<AttributeModel> attributeDelete = DeleteSpec<AttributeModel>(
  kind: attributeKind,
  title: (l10n) => l10n.dialog_attribute_delete_title,
  key: (model) => model.key,
  name: (model) => model.uiName,
);
