import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// `StoreProvider.state` listens by default: the widget whose context reads
/// it rebuilds on every action from then on, even when it read the state
/// only once in a callback - for a router's context that is the whole app.
/// What a widget shows comes from a `StoreConnector`, which rebuilds only
/// when its view changes; everything else reads with `notify: false`.
void main() {
  test('every direct read of the state leaves the reader alone', () {
    final call = RegExp(r'StoreProvider\.state<\w+>\(([^()]|\([^()]*\))*\)');
    final listening = <String>[];
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));
    for (final file in files) {
      final source = file.readAsStringSync();
      for (final match in call.allMatches(source)) {
        if (!match[0]!.contains('notify: false')) {
          final line = '\n'.allMatches(source.substring(0, match.start)).length;
          listening.add('${file.path}:${line + 1}');
        }
      }
    }

    expect(listening, isEmpty);
  });
}
