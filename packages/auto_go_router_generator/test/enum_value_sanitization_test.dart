import 'package:test/test.dart';

/// Tests for enum value sanitization logic.
/// This mirrors the _toValidEnumValue and _splitCamelCase methods from route_aggregator.dart
void main() {
  group('Enum Value Sanitization', () {
    group('_toValidEnumValue', () {
      test('converts simple name to lowerCamelCase', () {
        expect(toValidEnumValue('Home'), 'home');
        expect(toValidEnumValue('Settings'), 'settings');
      });

      test('handles name with spaces', () {
        expect(toValidEnumValue('HOME sweet'), 'homeSweet');
        expect(toValidEnumValue('User Profile Page'), 'userProfilePage');
        expect(toValidEnumValue('my page name'), 'myPageName');
      });

      test('handles PascalCase names', () {
        expect(toValidEnumValue('ProductList'), 'productList');
        expect(toValidEnumValue('UserDetails'), 'userDetails');
        expect(toValidEnumValue('HomePage'), 'homePage');
      });

      test('handles camelCase names', () {
        expect(toValidEnumValue('productList'), 'productList');
        expect(toValidEnumValue('userDetails'), 'userDetails');
      });

      test('handles names with hyphens', () {
        expect(toValidEnumValue('my-page'), 'myPage');
        expect(toValidEnumValue('user-profile-page'), 'userProfilePage');
      });

      test('handles names with underscores', () {
        expect(toValidEnumValue('my_page'), 'myPage');
        expect(toValidEnumValue('user_profile_page'), 'userProfilePage');
      });

      test('handles mixed separators', () {
        expect(toValidEnumValue('my-page_name here'), 'myPageNameHere');
        expect(toValidEnumValue('user_profile-page test'), 'userProfilePageTest');
      });

      test('handles all uppercase words', () {
        expect(toValidEnumValue('HOME'), 'home');
        expect(toValidEnumValue('API'), 'api');
        expect(toValidEnumValue('URL'), 'url');
      });

      test('handles mixed case with uppercase words', () {
        expect(toValidEnumValue('HOME sweet HOME'), 'homeSweetHome');
        expect(toValidEnumValue('API endpoint'), 'apiEndpoint');
      });

      test('handles empty string', () {
        expect(toValidEnumValue(''), '');
      });

      test('handles single character', () {
        expect(toValidEnumValue('A'), 'a');
        expect(toValidEnumValue('a'), 'a');
      });

      test('handles numbers at start', () {
        expect(toValidEnumValue('123Page'), 'page123Page');
        expect(toValidEnumValue('1stPage'), 'page1stPage');
      });

      test('handles numbers in middle', () {
        expect(toValidEnumValue('Page123'), 'page123');
        expect(toValidEnumValue('User2Profile'), 'user2Profile');
      });

      test('handles consecutive uppercase letters', () {
        expect(toValidEnumValue('XMLParser'), 'xmlparser');
        expect(toValidEnumValue('HTMLPage'), 'htmlpage');
      });

      test('handles only separators', () {
        expect(toValidEnumValue('   '), 'unnamed');
        expect(toValidEnumValue('---'), 'unnamed');
        expect(toValidEnumValue('___'), 'unnamed');
      });

      test('handles special characters', () {
        expect(toValidEnumValue('my@page'), 'my@page');
        expect(toValidEnumValue('page!name'), 'page!name');
      });

      test('preserves acronyms followed by lowercase', () {
        expect(toValidEnumValue('APIEndpoint'), 'apiendpoint');
        expect(toValidEnumValue('URLParser'), 'urlparser');
      });

      test('handles real-world route names', () {
        expect(toValidEnumValue('Counter'), 'counter');
        expect(toValidEnumValue('Splash'), 'splash');
        expect(toValidEnumValue('Profile'), 'profile');
        expect(toValidEnumValue('Test'), 'test');
      });
    });

    group('_splitCamelCase', () {
      test('splits PascalCase', () {
        expect(splitCamelCase('ProductList'), ['Product', 'List']);
        expect(splitCamelCase('UserDetailsPage'), ['User', 'Details', 'Page']);
      });

      test('splits camelCase', () {
        expect(splitCamelCase('productList'), ['product', 'List']);
        expect(splitCamelCase('userDetails'), ['user', 'Details']);
      });

      test('handles single word', () {
        expect(splitCamelCase('Home'), ['Home']);
        expect(splitCamelCase('home'), ['home']);
      });

      test('handles all uppercase', () {
        expect(splitCamelCase('HOME'), ['HOME']);
        expect(splitCamelCase('API'), ['API']);
      });

      test('handles empty string', () {
        expect(splitCamelCase(''), []);
      });

      test('handles single character', () {
        expect(splitCamelCase('A'), ['A']);
        expect(splitCamelCase('a'), ['a']);
      });

      test('handles consecutive uppercase', () {
        expect(splitCamelCase('XMLParser'), ['XMLParser']);
        expect(splitCamelCase('HTMLPage'), ['HTMLPage']);
      });

      test('handles numbers', () {
        expect(splitCamelCase('Page123'), ['Page123']);
        expect(splitCamelCase('User2Profile'), ['User2', 'Profile']);
      });
    });
  });
}

/// Converts a string to a valid Dart enum value (lowerCamelCase).
/// This is a copy of the logic from route_aggregator.dart for testing purposes.
String toValidEnumValue(String input) {
  if (input.isEmpty) return input;

  final parts = input.split(RegExp(r'[\s_\-]+'));
  final words = <String>[];

  for (final part in parts) {
    if (part.isEmpty) continue;
    words.addAll(splitCamelCase(part));
  }

  if (words.isEmpty) return 'unnamed';

  final result = StringBuffer();
  for (var i = 0; i < words.length; i++) {
    final word = words[i];
    if (word.isEmpty) continue;

    if (i == 0) {
      result.write(word.toLowerCase());
    } else {
      result.write(word[0].toUpperCase());
      if (word.length > 1) {
        result.write(word.substring(1).toLowerCase());
      }
    }
  }

  final enumValue = result.toString();

  if (enumValue.isNotEmpty && RegExp(r'^[0-9]').hasMatch(enumValue)) {
    return 'page$enumValue';
  }

  return enumValue.isEmpty ? 'unnamed' : enumValue;
}

/// Splits a camelCase or PascalCase string into words.
/// This is a copy of the logic from route_aggregator.dart for testing purposes.
List<String> splitCamelCase(String input) {
  if (input.isEmpty) return [];

  final words = <String>[];
  final buffer = StringBuffer();

  for (var i = 0; i < input.length; i++) {
    final char = input[i];
    final isUpper = char.toUpperCase() == char && char.toLowerCase() != char;

    if (isUpper && buffer.isNotEmpty) {
      final prevContent = buffer.toString();
      final prevWasAllUpper = prevContent == prevContent.toUpperCase() &&
          prevContent.toLowerCase() != prevContent;

      if (!prevWasAllUpper) {
        words.add(buffer.toString());
        buffer.clear();
      }
    }

    buffer.write(char);
  }

  if (buffer.isNotEmpty) {
    words.add(buffer.toString());
  }

  return words;
}
