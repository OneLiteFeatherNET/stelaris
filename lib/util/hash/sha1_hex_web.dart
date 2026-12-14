import 'dart:js_interop';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:web/web.dart' as web;

/// The SHA-1 of [bytes] as lowercase hex, computed by the browser.
///
/// The browser's digest is native and does not block the page, while SHA-1
/// in Dart takes about 130 ms for an 8 MB file compiled to Wasm and close to
/// three seconds compiled to JS. The browser only offers it in a secure
/// context, so a deployment on plain HTTP computes it in Dart as before.
Future<String> sha1Hex(Uint8List bytes) async {
  if (!web.window.isSecureContext) return sha1.convert(bytes).toString();
  final digest =
      await web.window.crypto.subtle.digest('SHA-1'.toJS, bytes.toJS).toDart
          as JSArrayBuffer;
  final StringBuffer hex = StringBuffer();
  for (final int byte in digest.toDart.asUint8List()) {
    hex.write(byte.toRadixString(16).padLeft(2, '0'));
  }
  return hex.toString();
}
