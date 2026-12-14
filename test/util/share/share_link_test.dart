import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/util/share/share_link.dart';

void main() {
  group('shareLink', () {
    test('names the route below the host the app is served from', () {
      expect(
        shareLink(
          Uri.parse('https://stelaris.example/'),
          '/projects/42/items/i1',
        ).toString(),
        'https://stelaris.example/projects/42/items/i1',
      );
    });

    test('keeps the sub path of a deployment below one', () {
      for (final base in [
        'https://host.example/ui/',
        'https://host.example/ui',
      ]) {
        expect(
          shareLink(Uri.parse(base), '/projects/42/items/i1').toString(),
          'https://host.example/ui/projects/42/items/i1',
        );
      }
    });

    test('keeps the port and the tab of the route', () {
      expect(
        shareLink(
          Uri.parse('http://localhost:8080/'),
          '/projects/42/items/i1?tab=lore',
        ).toString(),
        'http://localhost:8080/projects/42/items/i1?tab=lore',
      );
    });

    test('takes nothing else from the address it is built from', () {
      expect(
        shareLink(
          Uri.parse('https://user:secret@host.example/ui/?debug=1#top'),
          '/projects/42/items/i1',
        ).toString(),
        'https://host.example/ui/projects/42/items/i1',
      );
    });

    test('keeps an escaped id escaped', () {
      expect(
        shareLink(
          Uri.parse('https://host.example/'),
          '/projects/42/items/a%2Fb',
        ).toString(),
        'https://host.example/projects/42/items/a%2Fb',
      );
    });
  });
}
