import 'dart:async';
import 'dart:typed_data';

import 'package:async_redux/async_redux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/api/service/client/sound_client_api.dart';
import 'package:stelaris/api/service/sound/sound_file_loader.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/feature/asset/loading/asset_library.dart';
import 'package:stelaris/feature/asset/upload/asset_file_drop_target.dart';
import 'package:stelaris/feature/dialogs/delete_dialog.dart';
import 'package:stelaris/feature/sound/card/sound_file_card.dart';
import 'package:stelaris/feature/sound/playback/sound_decoder.dart';
import 'package:stelaris/feature/sound/playback/sound_playback_controller.dart';
import 'package:stelaris/feature/sound/playback/sound_player.dart';
import 'package:stelaris/feature/sound/playback/sound_waveform.dart';
import 'package:stelaris/feature/sound/sound_file_entries.dart';
import 'package:stelaris/feature/sound/picker/sound_picker_cards.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/l10n/app_localizations_delegates.dart';
import 'package:stelaris_models/stelaris_models.dart';

import '../../support/fake_http_client_adapter.dart';
import '../../support/rebuilds.dart';

class _Loader implements SoundFileLoader {
  @override
  Future<SoundFile> load(String projectId, SoundFileSource source) async =>
      SoundFile(bytes: Uint8List(0), mimeType: 'audio/ogg');
}

class _Decoder implements SoundDecoder {
  @override
  Future<SoundWaveform> waveform(SoundFile file, {int buckets = 64}) async =>
      const SoundWaveform(peaks: [1], duration: Duration(seconds: 1));
}

/// Decodes when the test completes the waveform, one file after the other.
class _ManualDecoder implements SoundDecoder {
  final List<Completer<SoundWaveform>> pending = [];

  @override
  Future<SoundWaveform> waveform(SoundFile file, {int buckets = 64}) {
    final completer = Completer<SoundWaveform>();
    pending.add(completer);
    return completer.future;
  }
}

SoundFileSource _file(String id) => SoundFileSource(
  id: 's-$id',
  name: 'vulpes:ui/$id',
  volume: 1,
  pitch: 1,
  attenuationDistance: 16,
  preload: false,
  type: 'file',
  weight: 1,
  assetId: 'a-$id',
);

Store<AppState> _store(List<SoundFileSource> files) => Store<AppState>(
  initialState: const AppState().copyWith(
    selectedProject: const Project(
      displayName: 'P',
      id: 'proj-1',
      key: 'vulpes',
    ),
    selectedSoundEvent: SoundEventModel(
      id: 'e-1',
      uiName: 'Click',
      files: PaginatedResult(
        items: files,
        totalItems: files.length,
        totalPages: 1,
        currentPage: 1,
        pageSize: 10,
      ),
    ),
  ),
);

class _Library extends AssetLibrary {
  _Library(this.sounds) : super(ApiService().assetApi);

  final List<AssetModel> sounds;

  @override
  Future<List<AssetModel>> assetsOf(String projectId, AssetKind kind) async =>
      kind == AssetKind.SOUND ? sounds : const [];
}

class _Player implements SoundPlayer {
  @override
  void dispose() {}

  @override
  Duration get position => Duration.zero;

  @override
  Future<void> play(
    SoundFile file, {
    required double volume,
    required double pitch,
    Duration from = Duration.zero,
  }) async {}

  @override
  void stop() {}

  @override
  void pause() {}

  @override
  void resume() {}

  @override
  void seek(Duration position) {}

  @override
  void adjust({required double volume, required double pitch}) {}
}

void main() {
  testWidgets('switching tabs away and back keeps the loaded files', (
    tester,
  ) async {
    const click = SoundFileSource(
      id: 's-1',
      name: 'vulpes:ui/click',
      volume: 1,
      pitch: 1,
      attenuationDistance: 16,
      preload: false,
      type: 'file',
      weight: 1,
      assetId: 'a-1',
    );
    final store = Store<AppState>(
      initialState: const AppState().copyWith(
        selectedProject: const Project(
          displayName: 'P',
          id: 'proj-1',
          key: 'vulpes',
        ),
        selectedSoundEvent: SoundEventModel(
          id: 'e-1',
          uiName: 'Click',
          files: const PaginatedResult(
            items: [click],
            totalItems: 1,
            totalPages: 1,
            currentPage: 1,
            pageSize: 10,
          ),
        ),
      ),
    );
    final playback = SoundPlaybackController(
      loader: _Loader(),
      player: _Player(),
      decoder: _Decoder(),
    );
    addTearDown(playback.dispose);
    var nameReads = 0;

    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: store,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: DefaultTabController(
              length: 2,
              initialIndex: 1,
              child: Column(
                children: [
                  const TabBar(
                    tabs: [
                      Tab(text: 'A'),
                      Tab(text: 'B'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        const Text('general'),
                        SoundFileEntryPage(
                          playback: playback,
                          soundAssetNames: (_) async {
                            nameReads++;
                            return {'a-1': 'Click'};
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(nameReads, 1);
    expect(find.text('Click'), findsWidgets);

    await tester.tap(find.text('A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('B'));
    await tester.pump();

    // Shown at once while the tab slides in, without reading the names
    // again.
    expect(
      find.byKey(const Key('sound_file_card_loading'), skipOffstage: false),
      findsNothing,
    );
    expect(find.text('Click', skipOffstage: false), findsWidgets);
    await tester.pumpAndSettle();
    expect(nameReads, 1);
  });

  testWidgets('a waveform read rebuilds only the card it belongs to', (
    tester,
  ) async {
    final decoder = _ManualDecoder();
    final playback = SoundPlaybackController(
      loader: _Loader(),
      player: _Player(),
      decoder: decoder,
    );
    addTearDown(playback.dispose);

    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: _store([_file('one'), _file('two')]),
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SoundFileEntryPage(
              playback: playback,
              soundAssetNames: (_) async => {'a-one': 'One', 'a-two': 'Two'},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(decoder.pending, hasLength(2));

    final second = find.byType(SoundFileCard).at(1);
    final before = tester.widget(second);
    decoder.pending.first.complete(
      const SoundWaveform(peaks: [1], duration: Duration(seconds: 1)),
    );
    await tester.pump();
    await tester.pump();

    expect(identical(tester.widget(second), before), isTrue);
  });

  testWidgets('a change elsewhere in the state leaves the page as it is', (
    tester,
  ) async {
    final playback = SoundPlaybackController(
      loader: _Loader(),
      player: _Player(),
      decoder: _Decoder(),
    );
    addTearDown(playback.dispose);
    final store = _store([_file('one')]);
    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: store,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SoundFileEntryPage(
              playback: playback,
              soundAssetNames: (_) async => {'a-one': 'One'},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final rebuilds = await rebuildsOf<SoundFileEntryPage>(() async {
      store.dispatch(ChangeUnrelatedStateAction());
      await tester.pumpAndSettle();
    });

    expect(rebuilds, 0);
  });

  group('add', () {
    const bell = AssetModel(
      id: 'a-bell',
      projectId: 'proj-1',
      key: 'vulpes:ui/bell',
      displayName: 'Bell',
      kind: AssetKind.SOUND,
      fileName: 'bell.ogg',
      contentType: 'audio/ogg',
      size: 4,
      sha1: 'sha-bell',
    );

    Future<void> pumpPage(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1400, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final playback = SoundPlaybackController(
        loader: _Loader(),
        player: _Player(),
        decoder: _Decoder(),
      );
      addTearDown(playback.dispose);
      await tester.pumpWidget(
        StoreProvider<AppState>(
          // With a file, so the page reads none from the backend.
          store: _store([_file('old')]),
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SoundFileEntryPage(
                playback: playback,
                soundAssetNames: (_) async => {'a-bell': 'Bell'},
                library: _Library([bell]),
                uploadSound: ({
                  required key,
                  required displayName,
                  required fileName,
                  required bytes,
                  onSendProgress,
                }) => throw UnimplementedError(),
                pickFiles: () async => const [],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> openAdd(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('sound_files_add')));
      await tester.pumpAndSettle();
    }

    testWidgets('chosen sounds are added to the event', (tester) async {
      final requests = <(String, Object?)>[];
      (ApiService().soundApi as SoundClientApi)
          .apiClient
          .dio
          .httpClientAdapter = FakeHttpClientAdapter((options) {
        requests.add((options.uri.path, options.data));
        return FakeHttpClientAdapter.response({
          'id': 's-bell',
          'name': 'vulpes:ui/bell',
          'volume': 1.0,
          'pitch': 1.0,
          'attenuationDistance': 16,
          'preload': false,
          'type': 'file',
          'weight': 1,
          'assetId': 'a-bell',
        });
      });
      await pumpPage(tester);

      await openAdd(tester);
      expect(find.text('Add sounds'), findsOneWidget);
      await tester.tap(find.byType(SoundAssetCard));
      await tester.pump();
      await tester.tap(find.text('Add 1'));
      await tester.pumpAndSettle();

      expect(find.byType(Dialog), findsNothing);
      final (path, data) = requests.single;
      expect(path, endsWith('/e-1/sources'));
      expect((data! as Map)['assetId'], 'a-bell');
      expect((data as Map)['name'], 'vulpes:ui/bell');
      expect(find.byType(SoundFileCard), findsNWidgets(2));
    });

    testWidgets('adding by hand is a step of the same dialog', (tester) async {
      await pumpPage(tester);

      await openAdd(tester);
      await tester.tap(find.byKey(const Key('sound_picker_manual')));
      await tester.pumpAndSettle();
      expect(find.text('Create sound'), findsOneWidget);

      await tester.tap(find.byKey(const Key('sound_file_back')));
      await tester.pumpAndSettle();
      expect(find.text('Add sounds'), findsOneWidget);

      await tester.tap(find.byKey(const Key('sound_picker_manual')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Add sounds'), findsOneWidget, reason: 'a step back');
    });

    testWidgets('the page takes no dropped files while the dialog is open', (
      tester,
    ) async {
      await pumpPage(tester);
      final addButton = find.byKey(const Key('sound_files_add'));
      bool pageTakesFiles() => tester
          .widget<AssetFileDropTarget>(
            find.ancestor(
              of: addButton,
              matching: find.byType(AssetFileDropTarget),
            ),
          )
          .enabled;

      expect(pageTakesFiles(), isTrue);

      await openAdd(tester);
      expect(pageTakesFiles(), isFalse);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(pageTakesFiles(), isTrue);
    });
  });

  testWidgets('deleting a file asks in the delete dialog of the other lists', (
    tester,
  ) async {
    final playback = SoundPlaybackController(
      loader: _Loader(),
      player: _Player(),
      decoder: _Decoder(),
    );
    addTearDown(playback.dispose);
    final store = _store([_file('one')]);

    await tester.pumpWidget(
      StoreProvider<AppState>(
        store: store,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SoundFileEntryPage(
              playback: playback,
              soundAssetNames: (_) async => {'a-one': 'One'},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Delete'));
    await tester.pumpAndSettle();

    expect(find.byType(DeleteDialog<SoundFileSource>), findsOneWidget);
    expect(find.text('Delete file'), findsOneWidget);
    expect(
      find.textContaining('Are you sure you want to delete One?'),
      findsOneWidget,
    );
    expect(
      find.textContaining('The uploaded sound stays in the project.'),
      findsOneWidget,
    );
    expect(find.text('This action cannot be undone.'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(DeleteDialog<SoundFileSource>), findsNothing);
    expect(store.state.selectedSoundEvent!.files.items, hasLength(1));
  });
}
