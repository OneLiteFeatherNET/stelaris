import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/api/state/actions/unsaved_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';

void main() {
  const item = ItemModel(id: 'item-1', uiName: 'Ruby Sword');

  late Store<AppState> store;

  setUp(() => store = Store<AppState>(initialState: const AppState()));

  test(
    'selecting is clean, each form update action marks its own section',
    () async {
      await store.dispatchAndWait(SelectModelAction(itemKind, item));
      expect(store.state.unsavedChanges, isNull);

      await store.dispatchAndWait(
        UpdateModelAction(itemKind, item.copyWith(uiName: 'Emerald Sword')),
      );
      expect(store.state.unsavedChanges, NavigationEntry.items);

      await store.dispatchAndWait(
        UpdateModelAction(advancementKind, const AdvancementModel(uiName: 'n')),
      );
      expect(store.state.unsavedChanges, NavigationEntry.advancements);

      await store.dispatchAndWait(
        UpdateModelAction(fontKind, const FontModel(uiName: 'f')),
      );
      expect(store.state.unsavedChanges, NavigationEntry.font);

      await store.dispatchAndWait(
        UpdateModelAction(soundKind, SoundEventModel(uiName: 's')),
      );
      expect(store.state.unsavedChanges, NavigationEntry.sound);
    },
  );

  test('removing the selection clears its own section only', () async {
    await store.dispatchAndWait(SelectModelAction(itemKind, item));
    await store.dispatchAndWait(UpdateModelAction(itemKind, item));
    await store.dispatchAndWait(RemoveSelectModelAction(fontKind));
    expect(store.state.unsavedChanges, NavigationEntry.items);

    await store.dispatchAndWait(RemoveSelectModelAction(itemKind));
    expect(store.state.unsavedChanges, isNull);
  });

  test('DiscardUnsavedChangesAction clears the flag', () async {
    await store.dispatchAndWait(UpdateModelAction(itemKind, item));
    await store.dispatchAndWait(DiscardUnsavedChangesAction());
    expect(store.state.unsavedChanges, isNull);
  });
}
