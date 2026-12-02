import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// Defines all typedef function for the card which displays data from a model
typedef ValueUpdate<E> = void Function(E value);

/// Deletes [value] for a delete dialog and tells whether it went through;
/// the dialog waits for it and stays open when it didn't.
typedef MapToDeleteSuccessfully<E> = FutureOr<bool> Function(E value);

/// ModeList functions
typedef MapToDataModelItem<E extends DataModel> = Widget Function(E value);
