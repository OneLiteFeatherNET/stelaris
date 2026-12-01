import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'file_dialog_focus.dart';
import 'picked_asset_file.dart';

/// Opens the browser's file dialog for an asset file, offering the file
/// types in [accept]. Resolves to the chosen file, or null when the dialog
/// is cancelled. Fails when the chosen file can't be read.
Future<PickedAssetFile?> pickAssetFile({
  String accept = '.png,.json,.bbmodel',
}) {
  final completer = Completer<PickedAssetFile?>();
  final input = web.HTMLInputElement()
    ..type = 'file'
    ..accept = accept
    ..style.display = 'none';

  void finish(Future<PickedAssetFile?> picked) {
    if (completer.isCompleted) return;
    FileDialogFocus.closed();
    completer.complete(picked);
    input.remove();
  }

  input.onchange = ((web.Event _) {
    final file = input.files?.item(0);
    finish(file == null ? Future.value() : readAssetFile(file));
  }).toJS;
  input.oncancel = ((web.Event _) => finish(Future.value())).toJS;

  // Some browsers only open the dialog for an input that is in the page.
  web.document.body?.append(input);
  FileDialogFocus.opened();
  input.click();
  return completer.future;
}

/// Opens the browser's file dialog for several asset files, offering the
/// file types in [accept]. Resolves to the chosen files, none when the
/// dialog is cancelled; each is read only when asked to.
Future<List<PendingAssetFile>> pickAssetFiles({
  String accept = '.png,.json,.bbmodel',
}) {
  final completer = Completer<List<PendingAssetFile>>();
  final input = web.HTMLInputElement()
    ..type = 'file'
    ..accept = accept
    ..multiple = true
    ..style.display = 'none';

  void finish(List<PendingAssetFile> files) {
    if (completer.isCompleted) return;
    FileDialogFocus.closed();
    completer.complete(files);
    input.remove();
  }

  input.onchange = ((web.Event _) => finish(pendingAssetFiles(input.files)))
      .toJS;
  input.oncancel = ((web.Event _) => finish(const [])).toJS;

  web.document.body?.append(input);
  FileDialogFocus.opened();
  input.click();
  return completer.future;
}

/// The files of [files], each read only when asked to.
List<PendingAssetFile> pendingAssetFiles(web.FileList? files) => [
  for (var i = 0; i < (files?.length ?? 0); i++)
    if (files!.item(i) case final file?)
      PendingAssetFile(name: file.name, read: () => readAssetFile(file)),
];

/// Reads the name and the bytes of [file]. A file larger than
/// [maxAssetFileBytes] fails with [AssetFileTooLarge] without being read.
Future<PickedAssetFile> readAssetFile(web.File file) async {
  if (file.size > maxAssetFileBytes) {
    throw AssetFileTooLarge(name: file.name, size: file.size);
  }
  final buffer = await file.arrayBuffer().toDart;
  return PickedAssetFile(name: file.name, bytes: buffer.toDart.asUint8List());
}
