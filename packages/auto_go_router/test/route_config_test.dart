import 'package:test/test.dart';
import 'package:auto_go_router/auto_go_router.dart';

void main() {
  group('RouteConfig', () {
    group('Constructor', () {
      test('creates with required parameters', () {
        const config = RouteConfig(
          className: 'HomePage',
          importPath: 'package:example/pages/home_page.dart',
          path: '/home',
          name: 'Home',
        );

        expect(config.className, 'HomePage');
        expect(config.importPath, 'package:example/pages/home_page.dart');
        expect(config.path, '/home');
        expect(config.name, 'Home');
      });

      test('has correct default values', () {
        const config = RouteConfig(
          className: 'TestPage',
          importPath: 'test.dart',
          path: '/test',
          name: 'Test',
        );

        expect(config.pathParams, isEmpty);
        expect(config.wrapWithBloc, isNull);
        expect(config.useServiceLocator, isFalse);
        expect(config.extrasType, isNull);
        expect(config.extrasParamName, 'props');
        expect(config.shellGroup, isNull);
        expect(config.transition, PageTransitionType.platform);
        expect(config.isInitial, isFalse);
        expect(config.pathParamMappings, isEmpty);
        expect(config.constructorParams, isEmpty);
      });

      test('accepts all optional parameters', () {
        const config = RouteConfig(
          className: 'ProfilePage',
          importPath: 'profile.dart',
          path: '/profile/:id',
          name: 'Profile',
          pathParams: ['id'],
          wrapWithBloc: 'ProfileBloc',
          useServiceLocator: true,
          extrasType: 'ProfileProps',
          extrasParamName: 'data',
          shellGroup: 'mainNav',
          transition: PageTransitionType.fade,
          isInitial: true,
          pathParamMappings: {'id': 'userId'},
          constructorParams: [
            ConstructorParam(name: 'userId', type: 'String', isRequired: true),
          ],
        );

        expect(config.pathParams, ['id']);
        expect(config.wrapWithBloc, 'ProfileBloc');
        expect(config.useServiceLocator, isTrue);
        expect(config.extrasType, 'ProfileProps');
        expect(config.extrasParamName, 'data');
        expect(config.shellGroup, 'mainNav');
        expect(config.transition, PageTransitionType.fade);
        expect(config.isInitial, isTrue);
        expect(config.pathParamMappings, {'id': 'userId'});
        expect(config.constructorParams.length, 1);
      });
    });

    group('enumValue', () {
      test('removes Page suffix and converts to lowerCamelCase', () {
        const config = RouteConfig(
          className: 'HomePage',
          importPath: 'home.dart',
          path: '/home',
          name: 'Home',
        );
        expect(config.enumValue, 'home');
      });

      test('removes Screen suffix', () {
        const config = RouteConfig(
          className: 'SettingsScreen',
          importPath: 'settings.dart',
          path: '/settings',
          name: 'Settings',
        );
        expect(config.enumValue, 'settings');
      });

      test('removes View suffix', () {
        const config = RouteConfig(
          className: 'ProfileView',
          importPath: 'profile.dart',
          path: '/profile',
          name: 'Profile',
        );
        expect(config.enumValue, 'profile');
      });

      test('removes Widget suffix', () {
        const config = RouteConfig(
          className: 'DashboardWidget',
          importPath: 'dashboard.dart',
          path: '/dashboard',
          name: 'Dashboard',
        );
        expect(config.enumValue, 'dashboard');
      });

      test('handles multi-word class names', () {
        const config = RouteConfig(
          className: 'UserDetailsPage',
          importPath: 'user_details.dart',
          path: '/user-details',
          name: 'UserDetails',
        );
        expect(config.enumValue, 'userDetails');
      });

      test('handles class name without suffix', () {
        const config = RouteConfig(
          className: 'Counter',
          importPath: 'counter.dart',
          path: '/counter',
          name: 'Counter',
        );
        expect(config.enumValue, 'counter');
      });

      test('handles class name that is just the suffix', () {
        const config = RouteConfig(
          className: 'Page',
          importPath: 'page.dart',
          path: '/page',
          name: 'Page',
        );
        expect(config.enumValue, 'page');
      });
    });

    group('hasComplexBuilder', () {
      test('returns false for simple route', () {
        const config = RouteConfig(
          className: 'SimplePage',
          importPath: 'simple.dart',
          path: '/simple',
          name: 'Simple',
        );
        expect(config.hasComplexBuilder, isFalse);
      });

      test('returns true when wrapWithBloc is set', () {
        const config = RouteConfig(
          className: 'BlocPage',
          importPath: 'bloc.dart',
          path: '/bloc',
          name: 'Bloc',
          wrapWithBloc: 'MyBloc',
        );
        expect(config.hasComplexBuilder, isTrue);
      });

      test('returns true when extrasType is set', () {
        const config = RouteConfig(
          className: 'ExtrasPage',
          importPath: 'extras.dart',
          path: '/extras',
          name: 'Extras',
          extrasType: 'MyProps',
        );
        expect(config.hasComplexBuilder, isTrue);
      });

      test('returns true when pathParams is not empty', () {
        const config = RouteConfig(
          className: 'ParamsPage',
          importPath: 'params.dart',
          path: '/params/:id',
          name: 'Params',
          pathParams: ['id'],
        );
        expect(config.hasComplexBuilder, isTrue);
      });

      test('returns true when constructor has required param without default', () {
        const config = RouteConfig(
          className: 'RequiredPage',
          importPath: 'required.dart',
          path: '/required',
          name: 'Required',
          constructorParams: [
            ConstructorParam(
              name: 'data',
              type: 'String',
              isRequired: true,
              hasDefaultValue: false,
            ),
          ],
        );
        expect(config.hasComplexBuilder, isTrue);
      });

      test('returns false when constructor param has default value', () {
        const config = RouteConfig(
          className: 'DefaultPage',
          importPath: 'default.dart',
          path: '/default',
          name: 'Default',
          constructorParams: [
            ConstructorParam(
              name: 'data',
              type: 'String',
              hasDefaultValue: true,
            ),
          ],
        );
        expect(config.hasComplexBuilder, isFalse);
      });

      test('ignores key parameter', () {
        const config = RouteConfig(
          className: 'KeyPage',
          importPath: 'key.dart',
          path: '/key',
          name: 'Key',
          constructorParams: [
            ConstructorParam(
              name: 'key',
              type: 'Key?',
              isRequired: false,
              hasDefaultValue: false,
            ),
          ],
        );
        expect(config.hasComplexBuilder, isFalse);
      });
    });

    group('toKebabCase', () {
      test('converts PascalCase to kebab-case', () {
        expect(RouteConfig.toKebabCase('HomePage'), 'home-page');
        expect(RouteConfig.toKebabCase('UserDetails'), 'user-details');
        expect(RouteConfig.toKebabCase('ProductListPage'), 'product-list-page');
      });

      test('handles single word', () {
        expect(RouteConfig.toKebabCase('Home'), 'home');
        expect(RouteConfig.toKebabCase('Settings'), 'settings');
      });

      test('handles already lowercase', () {
        expect(RouteConfig.toKebabCase('home'), 'home');
        expect(RouteConfig.toKebabCase('settings'), 'settings');
      });

      test('handles empty string', () {
        expect(RouteConfig.toKebabCase(''), '');
      });

      test('handles single character', () {
        expect(RouteConfig.toKebabCase('A'), 'a');
        expect(RouteConfig.toKebabCase('a'), 'a');
      });

      test('handles consecutive uppercase', () {
        expect(RouteConfig.toKebabCase('APIEndpoint'), 'a-p-i-endpoint');
        expect(RouteConfig.toKebabCase('HTMLPage'), 'h-t-m-l-page');
      });

      test('handles numbers', () {
        expect(RouteConfig.toKebabCase('Page123'), 'page123');
        expect(RouteConfig.toKebabCase('User2Profile'), 'user2-profile');
      });
    });
  });

  group('ConstructorParam', () {
    test('creates with required parameters', () {
      const param = ConstructorParam(
        name: 'userId',
        type: 'String',
      );

      expect(param.name, 'userId');
      expect(param.type, 'String');
    });

    test('has correct default values', () {
      const param = ConstructorParam(
        name: 'test',
        type: 'int',
      );

      expect(param.isRequired, isFalse);
      expect(param.hasDefaultValue, isFalse);
      expect(param.isNamed, isTrue);
    });

    test('accepts all optional parameters', () {
      const param = ConstructorParam(
        name: 'data',
        type: 'Map<String, dynamic>',
        isRequired: true,
        hasDefaultValue: true,
        isNamed: false,
      );

      expect(param.name, 'data');
      expect(param.type, 'Map<String, dynamic>');
      expect(param.isRequired, isTrue);
      expect(param.hasDefaultValue, isTrue);
      expect(param.isNamed, isFalse);
    });

    test('handles nullable types', () {
      const param = ConstructorParam(
        name: 'optionalData',
        type: 'String?',
      );

      expect(param.type, 'String?');
    });

    test('handles generic types', () {
      const param = ConstructorParam(
        name: 'items',
        type: 'List<Item>',
      );

      expect(param.type, 'List<Item>');
    });

    test('handles complex generic types', () {
      const param = ConstructorParam(
        name: 'mapping',
        type: 'Map<String, List<int>>',
      );

      expect(param.type, 'Map<String, List<int>>');
    });
  });
}
