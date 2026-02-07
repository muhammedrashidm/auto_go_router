import 'package:test/test.dart';
import 'package:auto_go_router/auto_go_router.dart';

void main() {
  group('PageRoute Annotation', () {
    group('Constructor Parameters', () {
      test('default values are correct', () {
        const route = PageRoute();

        expect(route.path, isNull);
        expect(route.name, isNull);
        expect(route.pathParams, isEmpty);
        expect(route.wrapWithBloc, isNull);
        expect(route.useServiceLocator, isFalse);
        expect(route.extrasType, isNull);
        expect(route.extrasParamName, 'props');
        expect(route.shellGroup, isNull);
        expect(route.transition, PageTransitionType.platform);
        expect(route.isInitial, isFalse);
        expect(route.pathParamMappings, isEmpty);
      });

      test('custom path is set correctly', () {
        const route = PageRoute(path: '/custom/path');
        expect(route.path, '/custom/path');
      });

      test('custom name is set correctly', () {
        const route = PageRoute(name: 'CustomName');
        expect(route.name, 'CustomName');
      });

      test('path and name can be set together', () {
        const route = PageRoute(
          path: '/my-custom-path',
          name: 'MyCustomRoute',
        );
        expect(route.path, '/my-custom-path');
        expect(route.name, 'MyCustomRoute');
      });

      test('pathParams is set correctly', () {
        const route = PageRoute(pathParams: ['id', 'userId']);
        expect(route.pathParams, ['id', 'userId']);
        expect(route.pathParams.length, 2);
      });

      test('single pathParam works', () {
        const route = PageRoute(pathParams: ['id']);
        expect(route.pathParams, ['id']);
      });

      test('wrapWithBloc is set correctly', () {
        const route = PageRoute(wrapWithBloc: 'MyBloc');
        expect(route.wrapWithBloc, 'MyBloc');
      });

      test('useServiceLocator defaults to false', () {
        const route = PageRoute(wrapWithBloc: 'MyBloc');
        expect(route.useServiceLocator, isFalse);
      });

      test('useServiceLocator can be enabled', () {
        const route = PageRoute(
          wrapWithBloc: 'MyBloc',
          useServiceLocator: true,
        );
        expect(route.useServiceLocator, isTrue);
      });

      test('extrasType is set correctly (deprecated)', () {
        // ignore: deprecated_member_use_from_same_package
        const route = PageRoute(extrasType: 'MyPropsType');
        // ignore: deprecated_member_use_from_same_package
        expect(route.extrasType, 'MyPropsType');
      });

      test('extrasParamName defaults to props', () {
        const route = PageRoute();
        expect(route.extrasParamName, 'props');
      });

      test('extrasParamName can be customized', () {
        const route = PageRoute(extrasParamName: 'data');
        expect(route.extrasParamName, 'data');
      });

      test('shellGroup is set correctly', () {
        const route = PageRoute(shellGroup: 'mainNav');
        expect(route.shellGroup, 'mainNav');
      });

      test('transition defaults to platform', () {
        const route = PageRoute();
        expect(route.transition, PageTransitionType.platform);
      });

      test('transition can be set to none', () {
        const route = PageRoute(transition: PageTransitionType.none);
        expect(route.transition, PageTransitionType.none);
      });

      test('transition can be set to fade', () {
        const route = PageRoute(transition: PageTransitionType.fade);
        expect(route.transition, PageTransitionType.fade);
      });

      test('transition can be set to slideRight', () {
        const route = PageRoute(transition: PageTransitionType.slideRight);
        expect(route.transition, PageTransitionType.slideRight);
      });

      test('transition can be set to slideBottom', () {
        const route = PageRoute(transition: PageTransitionType.slideBottom);
        expect(route.transition, PageTransitionType.slideBottom);
      });

      test('isInitial defaults to false', () {
        const route = PageRoute();
        expect(route.isInitial, isFalse);
      });

      test('isInitial can be set to true', () {
        const route = PageRoute(isInitial: true);
        expect(route.isInitial, isTrue);
      });

      test('pathParamMappings is set correctly', () {
        const route = PageRoute(
          pathParams: ['id'],
          pathParamMappings: {'id': 'userId'},
        );
        expect(route.pathParamMappings, {'id': 'userId'});
      });

      test('multiple pathParamMappings work', () {
        const route = PageRoute(
          pathParams: ['id', 'postId'],
          pathParamMappings: {'id': 'userId', 'postId': 'articleId'},
        );
        expect(route.pathParamMappings.length, 2);
        expect(route.pathParamMappings['id'], 'userId');
        expect(route.pathParamMappings['postId'], 'articleId');
      });
    });

    group('Complex Combinations', () {
      test('path with pathParams', () {
        const route = PageRoute(
          path: '/user/:id/posts/:postId',
          pathParams: ['id', 'postId'],
        );
        expect(route.path, '/user/:id/posts/:postId');
        expect(route.pathParams, ['id', 'postId']);
      });

      test('bloc wrapper with service locator', () {
        const route = PageRoute(
          wrapWithBloc: 'UserBloc',
          useServiceLocator: true,
        );
        expect(route.wrapWithBloc, 'UserBloc');
        expect(route.useServiceLocator, isTrue);
      });

      test('extras with custom param name', () {
        const route = PageRoute(
          extrasParamName: 'userData',
        );
        expect(route.extrasParamName, 'userData');
      });

      test('initial page with custom path', () {
        const route = PageRoute(
          path: '/',
          isInitial: true,
        );
        expect(route.path, '/');
        expect(route.isInitial, isTrue);
      });

      test('shell group with transition', () {
        const route = PageRoute(
          shellGroup: 'bottomNav',
          transition: PageTransitionType.fade,
        );
        expect(route.shellGroup, 'bottomNav');
        expect(route.transition, PageTransitionType.fade);
      });

      test('all parameters combined', () {
        const route = PageRoute(
          path: '/profile/:id',
          name: 'UserProfile',
          pathParams: ['id'],
          wrapWithBloc: 'ProfileBloc',
          useServiceLocator: true,
          extrasParamName: 'profileData',
          shellGroup: 'mainNav',
          transition: PageTransitionType.slideRight,
          isInitial: false,
          pathParamMappings: {'id': 'userId'},
        );

        expect(route.path, '/profile/:id');
        expect(route.name, 'UserProfile');
        expect(route.pathParams, ['id']);
        expect(route.wrapWithBloc, 'ProfileBloc');
        expect(route.useServiceLocator, isTrue);
        expect(route.extrasParamName, 'profileData');
        expect(route.shellGroup, 'mainNav');
        expect(route.transition, PageTransitionType.slideRight);
        expect(route.isInitial, isFalse);
        expect(route.pathParamMappings, {'id': 'userId'});
      });
    });

    group('Shorthand Annotations', () {
      test('noTransitionPage has none transition', () {
        expect(noTransitionPage.transition, PageTransitionType.none);
        expect(noTransitionPage.isInitial, isFalse);
      });

      test('initialPage has isInitial true', () {
        expect(initialPage.isInitial, isTrue);
        expect(initialPage.transition, PageTransitionType.platform);
      });
    });

    group('Edge Cases', () {
      test('empty pathParams list', () {
        const route = PageRoute(pathParams: []);
        expect(route.pathParams, isEmpty);
      });

      test('empty pathParamMappings map', () {
        const route = PageRoute(pathParamMappings: {});
        expect(route.pathParamMappings, isEmpty);
      });

      test('path with special characters', () {
        const route = PageRoute(path: '/api/v1/users/:id');
        expect(route.path, '/api/v1/users/:id');
      });

      test('name with spaces (should be handled by generator)', () {
        const route = PageRoute(name: 'User Profile Page');
        expect(route.name, 'User Profile Page');
      });

      test('name with mixed case', () {
        const route = PageRoute(name: 'HOME sweet HOME');
        expect(route.name, 'HOME sweet HOME');
      });

      test('path with query-like structure', () {
        const route = PageRoute(path: '/search');
        expect(route.path, '/search');
      });

      test('deeply nested path', () {
        const route = PageRoute(path: '/api/v2/users/:userId/posts/:postId/comments/:commentId');
        expect(route.path, '/api/v2/users/:userId/posts/:postId/comments/:commentId');
      });

      test('bloc name with generic type syntax', () {
        const route = PageRoute(wrapWithBloc: 'GenericBloc');
        expect(route.wrapWithBloc, 'GenericBloc');
      });

      test('shell group with special naming', () {
        const route = PageRoute(shellGroup: 'bottom_navigation_shell');
        expect(route.shellGroup, 'bottom_navigation_shell');
      });
    });
  });

  group('PageTransitionType Enum', () {
    test('has all expected values', () {
      expect(PageTransitionType.values.length, 5);
      expect(PageTransitionType.values, contains(PageTransitionType.platform));
      expect(PageTransitionType.values, contains(PageTransitionType.none));
      expect(PageTransitionType.values, contains(PageTransitionType.fade));
      expect(PageTransitionType.values, contains(PageTransitionType.slideRight));
      expect(PageTransitionType.values, contains(PageTransitionType.slideBottom));
    });

    test('platform is index 0', () {
      expect(PageTransitionType.platform.index, 0);
    });

    test('none is index 1', () {
      expect(PageTransitionType.none.index, 1);
    });

    test('fade is index 2', () {
      expect(PageTransitionType.fade.index, 2);
    });

    test('slideRight is index 3', () {
      expect(PageTransitionType.slideRight.index, 3);
    });

    test('slideBottom is index 4', () {
      expect(PageTransitionType.slideBottom.index, 4);
    });
  });
}
