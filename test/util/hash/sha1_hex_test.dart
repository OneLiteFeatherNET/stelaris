@Tags(['web'])
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/util/hash/sha1_hex.dart';

// Tagged web, so CI runs it in Chrome too and both implementations are held
// to the same digests.
void main() {
  Future<String> of(String text) => sha1Hex(utf8.encode(text));

  test('gives the known digest of an empty input', () async {
    expect(await of(''), 'da39a3ee5e6b4b0d3255bfef95601890afd80709');
  });

  test('gives the known digest of a short input, zero padded', () async {
    // The fifth byte is 0x06, written as two digits.
    expect(await of('abc'), 'a9993e364706816aba3e25717850c26c9cd0d89d');
  });

  test('gives the known digest of an input over several blocks', () async {
    expect(
      await sha1Hex(Uint8List.fromList(List.filled(1000, 0x61))),
      '291e9a6c66994949b57ba5e650361e98fc36b1ba',
    );
  });
}
