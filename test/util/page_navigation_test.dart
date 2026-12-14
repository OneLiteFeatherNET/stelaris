import 'package:flutter_test/flutter_test.dart';
import 'package:stelaris/util/page_navigation.dart';

void main() {
  group('pagePath', () {
    test('drops the project a page lives below', () {
      expect(pagePath('/projects/p/items'), '/items');
      expect(pagePath('/projects/p/items/detail'), '/items/detail');
      expect(pagePath('/projects/p/assets/models'), '/assets/models');
    });

    test('leaves a location outside the projects alone', () {
      expect(pagePath('/projects'), '/projects');
      expect(pagePath('/sign-in'), '/sign-in');
      expect(pagePath('/items'), '/items');
    });
  });

  group('projectIdOf', () {
    test('names the project a location lies below', () {
      expect(projectIdOf('/projects/p/items/detail'), 'p');
      expect(projectIdOf('/projects/p'), 'p');
    });

    test('is null outside the projects', () {
      expect(projectIdOf('/projects'), isNull);
      expect(projectIdOf('/items'), isNull);
    });
  });

  group('projectLocation', () {
    test('puts a page below its project, query included', () {
      expect(projectLocation('/items', 'p'), '/projects/p/items');
      expect(
        projectLocation('/assets/models?id=1', 'p'),
        '/projects/p/assets/models?id=1',
      );
    });

    test('is the project list without a project', () {
      expect(projectLocation('/items', null), projectSelectionRoute);
      expect(projectLocation('/items', ''), projectSelectionRoute);
    });

    test('is undone by pagePath', () {
      expect(pagePath(projectLocation('/fonts/detail', 'p')), '/fonts/detail');
    });
  });
}
