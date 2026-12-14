import 'package:async_redux/async_redux.dart';
import 'package:flutter/widgets.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Counts how often widgets of type [T] rebuild while [body] runs.
///
/// Uses the hook the widget inspector counts rebuilds with, so it sees every
/// rebuild of an element that was marked dirty, whatever made it dirty.
Future<int> rebuildsOf<T extends Widget>(Future<void> Function() body) async {
  var count = 0;
  final RebuildDirtyWidgetCallback? previous = debugOnRebuildDirtyWidget;
  debugOnRebuildDirtyWidget = (element, builtOnce) {
    if (element.widget is T) count++;
    previous?.call(element, builtOnce);
  };
  try {
    await body();
  } finally {
    debugOnRebuildDirtyWidget = previous;
  }
  return count;
}

/// Changes a part of the state no page shows - the known projects - so a
/// widget that rebuilds on it listens to the whole store.
class ChangeUnrelatedStateAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(
    projects: [
      ...state.projects,
      Project(
        id: 'unrelated-${state.projects.length}',
        displayName: 'U',
        key: 'u',
      ),
    ],
  );
}
