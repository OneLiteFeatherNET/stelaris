import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/feature/asset/upload/asset_file_types.dart';

void main() {
  test('takes the types a .ogg file is dragged as', () {
    expect(acceptsSoundType('audio/ogg'), isTrue);
    expect(acceptsSoundType('video/ogg'), isTrue);
    expect(acceptsSoundType('application/ogg'), isTrue);
    expect(acceptsSoundType('image/png'), isFalse);
    expect(acceptsSoundType('text/plain'), isFalse);
  });
}
