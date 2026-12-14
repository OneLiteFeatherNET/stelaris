import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// The SHA-1 of [bytes] as lowercase hex. Off the web it is computed in Dart.
Future<String> sha1Hex(Uint8List bytes) async => sha1.convert(bytes).toString();
