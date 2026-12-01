import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/asset/upload/asset_drop_info_line.dart';

PendingAssetFile _file(String name) => PendingAssetFile(
  name: name,
  read: () async => PickedAssetFile(name: name, bytes: Uint8List(1)),
);

void main() {
  testWidgets('keeps the files of the extension and counts the others', (
    tester,
  ) async {
    final controller = AssetDropInfoController(extension: '.ogg');
    addTearDown(controller.dispose);

    final taken = controller.take([
      _file('bell.ogg'),
      _file('Click.OGG'),
      _file('cover.png'),
    ]);

    expect(taken.map((file) => file.name), ['bell.ogg', 'Click.OGG']);
    expect(controller.skipped, 1);

    await tester.pump(const Duration(seconds: 6));
    expect(controller.skipped, 0);
  });

  testWidgets('leaves the count alone when every file fits', (tester) async {
    final controller = AssetDropInfoController(extension: '.ogg');
    addTearDown(controller.dispose);
    var notified = 0;
    controller.addListener(() => notified++);

    controller.take([_file('bell.ogg')]);

    expect(controller.skipped, 0);
    expect(notified, 0);
  });
}
