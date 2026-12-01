import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/feature/asset/picker/asset_sort.dart';
import 'package:stelaris_models/stelaris_models.dart';

AssetModel _asset(String key, {DateTime? created, DateTime? edited}) =>
    AssetModel(
      id: 'id-$key',
      projectId: 'p-1',
      key: key,
      displayName: key,
      kind: AssetKind.SOUND,
      fileName: '$key.ogg',
      contentType: 'audio/ogg',
      size: 1,
      sha1: 'sha-$key',
      creationDate: created,
      modificationDate: edited,
    );

List<String> _keys(List<AssetModel> assets, AssetSort sort) =>
    ([...assets]..sort(sort.comparator)).map((asset) => asset.key).toList();

void main() {
  final old = _asset('b', created: DateTime(2026), edited: DateTime(2026, 3));
  final young = _asset('c', created: DateTime(2026, 2), edited: DateTime(2026));
  final undated = _asset('a');
  final assets = [young, undated, old];

  test('sorts by key', () {
    expect(_keys(assets, AssetSort.key), ['a', 'b', 'c']);
  });

  test('sorts by creation, an asset without a date last', () {
    expect(_keys(assets, AssetSort.newest), ['c', 'b', 'a']);
    expect(_keys(assets, AssetSort.oldest), ['b', 'c', 'a']);
  });

  test('sorts by the last edit', () {
    expect(_keys(assets, AssetSort.edited), ['b', 'c', 'a']);
  });
}
