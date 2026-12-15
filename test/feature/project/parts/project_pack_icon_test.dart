import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/feature/asset/preview/texture_preview.dart';
import 'package:stelaris/feature/project/parts/project_pack_icon.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../../../support/fake_http_client_adapter.dart';
import '../../../support/pack_icon_pngs.dart';

Future<void> _pump(
  WidgetTester tester,
  Future<ProjectPackIcon?>? icon, {
  bool isSelected = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: ProjectLeading(icon: icon, isSelected: isSelected),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  group('loadProjectPackIcon', () {
    const project = Project(id: 'p-1', displayName: 'Pack', key: 'pack');
    late List<Uri> requests;

    void serve(ResponseBody Function() answer) {
      requests = [];
      ApiService().assetApi.apiClient.dio.httpClientAdapter =
          FakeHttpClientAdapter((options) {
            requests.add(options.uri);
            return answer();
          });
    }

    test('requests nothing for a project without an icon', () async {
      serve(() => ResponseBody.fromBytes(png16, 200));

      expect(await loadProjectPackIcon(project), isNull);
      expect(requests, isEmpty);
    });

    test('requests only the content and reads its size', () async {
      serve(() => ResponseBody.fromBytes(png16, 200));

      final icon = await loadProjectPackIcon(
        project.copyWith(packIconAssetId: 'icon-1'),
      );

      expect(requests.map((uri) => uri.path), [
        endsWith('project/p-1/asset/icon-1/content'),
      ]);
      expect(await icon!.bytes, png16);
      expect(icon.size, (width: 16, height: 16));
    });

    test('answers null when the content fails', () async {
      serve(() => ResponseBody.fromString('', 500));

      final icon = await loadProjectPackIcon(
        project.copyWith(packIconAssetId: 'icon-1'),
      );

      expect(icon, isNull);
    });
  });

  testWidgets('shows the pack icon as a thumbnail', (tester) async {
    await _pump(
      tester,
      Future.value(ProjectPackIcon(png16)),
    );
    await tester.pump();

    final thumbnail = tester.widget<TextureThumbnail>(
      find.byType(TextureThumbnail),
    );
    // The size comes from the PNG header, there is no asset to ask.
    expect((thumbnail.width, thumbnail.height), (16, 16));
    // The icon stands for the project, without the transparency squares.
    expect(thumbnail.checkerboard, isFalse);
    expect(find.byIcon(Icons.folder_outlined), findsNothing);
    final image = tester.widget<Image>(find.byType(Image));
    expect(
      ((image.image as ResizeImage).imageProvider as MemoryImage).bytes,
      png16,
    );
    expect(image.filterQuality, FilterQuality.none);
  });

  testWidgets('shows a folder while the icon loads', (tester) async {
    final pending = Completer<ProjectPackIcon?>();
    await _pump(tester, pending.future);

    expect(find.byIcon(Icons.folder_outlined), findsOneWidget);
    expect(find.byType(TextureThumbnail), findsNothing);
  });

  testWidgets('shows a folder for a project without a pack icon', (
    tester,
  ) async {
    await _pump(tester, Future.value());

    expect(find.byIcon(Icons.folder_outlined), findsOneWidget);
    expect(find.byType(TextureThumbnail), findsNothing);
  });

  testWidgets('fills the folder of the selected project', (tester) async {
    await _pump(tester, null, isSelected: true);

    expect(find.byIcon(Icons.folder), findsOneWidget);
  });

  testWidgets('takes the same room with and without an icon', (tester) async {
    await _pump(tester, null);
    final folder = tester.getSize(find.byType(ProjectLeading));

    await _pump(
      tester,
      Future.value(ProjectPackIcon(png16)),
    );
    await tester.pump();

    expect(tester.getSize(find.byType(ProjectLeading)), folder);
  });
}
