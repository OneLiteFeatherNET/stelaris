import 'dart:async';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/feature/asset/loading/asset_library.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';
import 'package:stelaris/feature/asset/upload/asset_upload_card.dart';
import 'package:stelaris/feature/sound/picker/sound_picker.dart';
import 'package:stelaris/feature/sound/picker/sound_picker_cards.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris_models/stelaris_models.dart';

AssetModel _sound(String id, String key, String name) => AssetModel(
  id: id,
  projectId: 'p-1',
  key: key,
  displayName: name,
  kind: AssetKind.SOUND,
  fileName: '$id.ogg',
  contentType: 'audio/ogg',
  size: 4,
  sha1: 'sha-$id',
);

final _click = _sound('s1', 'vulpes:ui/click', 'Click');
final _step = _sound('s2', 'vulpes:ui/step', 'Step');
final _hurt = _sound('s3', 'vulpes:entity/hurt', 'Hurt');

class _Library extends AssetLibrary {
  _Library(this.sounds) : super(ApiService().assetApi);

  final List<AssetModel> sounds;

  @override
  Future<List<AssetModel>> assetsOf(String projectId, AssetKind kind) async =>
      kind == AssetKind.SOUND ? sounds : const [];
}

/// Bytes of the name, so files of other names differ in content.
Uint8List _bytes(String name) => Uint8List.fromList(name.codeUnits);

PendingAssetFile _pending(String name) => PendingAssetFile(
  name: name,
  read: () async => PickedAssetFile(name: name, bytes: _bytes(name)),
);

/// What the picker handed on.
class _Outcome {
  final List<List<AssetModel>> added = [];
  final List<AssetModel> picked = [];
  int cancels = 0;
  int manuals = 0;
}

void main() {
  late _Outcome outcome;
  Completer<void>? uploadGate;
  var uploads = 0;

  Future<AssetModel> upload({
    required String key,
    required String displayName,
    required String fileName,
    required List<int> bytes,
    ProgressCallback? onSendProgress,
  }) async {
    uploads++;
    await uploadGate?.future;
    return _sound('new-$key', key, displayName);
  }

  Future<void> pumpPicker(
    WidgetTester tester, {
    List<AssetModel>? sounds,
    bool multiple = true,
    String? selectedKey,
    Set<String> inEventIds = const {},
    List<PendingAssetFile> picked = const [],
    List<PendingAssetFile> initialFiles = const [],
  }) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    outcome = _Outcome();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SoundPicker(
            projectId: 'p-1',
            namespace: 'vulpes',
            library: _Library(sounds ?? [_click, _step, _hurt]),
            upload: upload,
            pickFiles: () async => picked,
            keyFolder: 'ui',
            selectedKey: selectedKey,
            inEventIds: inEventIds,
            initialFiles: initialFiles,
            onAdd: multiple
                ? outcome.added.add
                : null,
            onPicked: multiple ? null : outcome.picked.add,
            onManual: () => outcome.manuals++,
            onCancel: () => outcome.cancels++,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() {
    uploadGate = null;
    uploads = 0;
  });

  Finder card(String name) =>
      find.ancestor(of: find.text(name), matching: find.byType(SoundAssetCard));

  testWidgets('lists the uploaded sounds by key', (tester) async {
    await pumpPicker(tester);

    final names = tester
        .widgetList<SoundAssetCard>(find.byType(SoundAssetCard))
        .map((card) => card.sound.displayName);
    expect(names, ['Hurt', 'Click', 'Step']);
  });

  testWidgets('adds the selected sounds in the order they were selected', (
    tester,
  ) async {
    await pumpPicker(tester);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
      reason: 'nothing is selected',
    );

    await tester.tap(card('Step'));
    await tester.tap(card('Click'));
    await tester.pump();
    await tester.tap(find.text('Add 2'));
    await tester.pump();

    expect(outcome.added.single.map((sound) => sound.displayName), [
      'Step',
      'Click',
    ]);
  });

  testWidgets('a second tap leaves a sound out again', (tester) async {
    await pumpPicker(tester);

    await tester.tap(card('Step'));
    await tester.pump();
    await tester.tap(card('Step'));
    await tester.pump();

    expect(find.text('Add 2'), findsNothing);
    expect(find.text('Add 1'), findsNothing);
  });

  testWidgets('one is chosen when only one is picked', (tester) async {
    await pumpPicker(tester, multiple: false, selectedKey: 'vulpes:ui/click');

    await tester.tap(card('Hurt'));
    await tester.pump();
    await tester.tap(find.text('Choose'));
    await tester.pump();

    expect(outcome.picked.single, _hurt);
  });

  testWidgets('preselects the sound with the given key', (tester) async {
    await pumpPicker(tester, multiple: false, selectedKey: 'vulpes:ui/click');

    await tester.tap(find.text('Choose'));
    await tester.pump();

    expect(outcome.picked.single, _click);
  });

  testWidgets('marks the sounds the event already plays', (tester) async {
    await pumpPicker(tester, inEventIds: {'s1'});

    expect(
      find.descendant(
        of: card('Click'),
        matching: find.byKey(const Key('sound_picker_in_event')),
      ),
      findsOneWidget,
    );
    expect(find.byKey(const Key('sound_picker_in_event')), findsOneWidget);
  });

  testWidgets('uploaded files show while they upload and end up selected', (
    tester,
  ) async {
    uploadGate = Completer<void>();
    await pumpPicker(tester, picked: [_pending('bell.ogg')]);

    await tester.tap(find.byKey(const Key('sound_picker_upload')));
    await tester.pump();
    await tester.pump();

    expect(find.byType(AssetUploadCard), findsOneWidget);
    expect(find.text('bell.ogg'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
      reason: 'nothing is added while files upload',
    );

    uploadGate!.complete();
    await tester.pumpAndSettle();

    expect(find.byType(AssetUploadCard), findsNothing);
    await tester.tap(find.text('Add 1'));
    await tester.pump();
    expect(outcome.added.single.single.key, 'vulpes:ui/bell');
  });

  testWidgets('a file already in the project selects that sound instead', (
    tester,
  ) async {
    final same = AssetModel(
      id: 's9',
      projectId: 'p-1',
      key: 'vulpes:ui/bell',
      displayName: 'Bell',
      kind: AssetKind.SOUND,
      fileName: 'bell.ogg',
      contentType: 'audio/ogg',
      size: 8,
      sha1: sha1.convert(_bytes('copy.ogg')).toString(),
    );
    await pumpPicker(
      tester,
      sounds: [_click, same],
      picked: [_pending('copy.ogg')],
    );

    await tester.tap(find.byKey(const Key('sound_picker_upload')));
    await tester.pump();
    await tester.pump();

    expect(uploads, 0);
    expect(find.byType(AssetUploadCard), findsNothing);
    expect(
      find.text('copy.ogg is already in the project as Bell'),
      findsOneWidget,
    );
    // The card glows a moment later, its glow starting from nothing.
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byKey(const Key('asset_card_flash')), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add 1'));
    expect(outcome.added.single.single.id, 's9');
  });

  testWidgets('files handed in on opening are uploaded', (tester) async {
    await pumpPicker(tester, initialFiles: [_pending('bell.ogg')]);

    expect(find.text('Bell'), findsOneWidget);
    expect(find.text('Add 1'), findsOneWidget);
  });

  testWidgets('a file other than .ogg is skipped and said so for a while', (
    tester,
  ) async {
    await pumpPicker(tester, picked: [_pending('bell.wav')]);

    await tester.tap(find.byKey(const Key('sound_picker_upload')));
    await tester.pumpAndSettle();

    expect(find.byType(AssetUploadCard), findsNothing);
    expect(
      find.text('One file skipped, only .ogg is supported'),
      findsOneWidget,
    );

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(
      find.text('One file skipped, only .ogg is supported'),
      findsNothing,
    );
    expect(
      find.text('Drop .ogg files anywhere here to add them, or'),
      findsOneWidget,
    );
  });

  testWidgets('the .ogg of mixed files are uploaded, the others skipped', (
    tester,
  ) async {
    await pumpPicker(
      tester,
      initialFiles: [
        _pending('bell.ogg'),
        _pending('cover.png'),
        _pending('notes.txt'),
      ],
    );
    await tester.pumpAndSettle();

    expect(find.text('Bell'), findsOneWidget);
    expect(
      find.text('2 files skipped, only .ogg is supported'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('the search narrows the grid down by name or key', (
    tester,
  ) async {
    await pumpPicker(tester);

    await tester.enterText(
      find.descendant(
        of: find.byKey(const Key('sound_picker_search')),
        matching: find.byType(TextField),
      ),
      'entity',
    );
    await tester.pump();

    expect(find.byType(SoundAssetCard), findsOneWidget);
    expect(find.text('Hurt'), findsOneWidget);
  });

  testWidgets('says how to start in a project without sounds', (tester) async {
    await pumpPicker(tester, sounds: const []);

    expect(find.text('This project has no sounds yet.'), findsOneWidget);
  });

  testWidgets('says above the grid that files can be dropped', (tester) async {
    await pumpPicker(tester);

    expect(
      find.text('Drop .ogg files anywhere here to add them, or'),
      findsOneWidget,
    );
  });

  testWidgets('the manual button leads to adding a file by hand', (
    tester,
  ) async {
    await pumpPicker(tester);

    expect(find.text('Vanilla sound or event'), findsOneWidget);
    await tester.tap(find.byKey(const Key('sound_picker_manual')));

    expect(outcome.manuals, 1);
  });
}
