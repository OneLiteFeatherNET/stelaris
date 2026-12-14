import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/auth/auth_session.dart';

import 'auth_session_settings_test.dart' show configWith;

void main() {
  group('AuthSession.returnUriFor', () {
    AuthSession sessionAt(String base) =>
        AuthSession(config: configWith(), baseHref: Uri.parse(base));

    test('returns to the route the link named, below the app', () {
      final session = sessionAt('https://stelaris.example/ui/');

      expect(
        session.returnUriFor('/projects/42/items/i1?tab=lore'),
        Uri.parse('https://stelaris.example/ui/projects/42/items/i1?tab=lore'),
      );
    });

    test('returns to the entry point without a route', () {
      final session = sessionAt('https://stelaris.example/');

      expect(
        session.returnUriFor(null),
        Uri.parse('https://stelaris.example/'),
      );
      expect(session.returnUriFor('/'), Uri.parse('https://stelaris.example/'));
    });

    // The link is written by whoever sends it: after the real sign-in it must
    // not lead to a look-alike page elsewhere.
    for (final hostile in [
      '/https://evil.example/login',
      'https://evil.example/login',
      '//evil.example/login',
      '/http://evil.example',
      '/https://user@evil.example',
      '/../outside',
    ]) {
      test('stays in the app for $hostile', () {
        final session = sessionAt('https://stelaris.example/ui/');
        final Uri target = session.returnUriFor(hostile);

        expect(target.host, 'stelaris.example');
        expect(target.scheme, 'https');
        expect(target.path, startsWith('/ui/'));
      });
    }
  });
}
