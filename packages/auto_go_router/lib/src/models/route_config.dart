import '../annotations/page.dart';

/// Configuration model representing a parsed @Page annotation.
///
/// This is used internally by the generator to store parsed annotation data
/// before generating the route code.
class RouteConfig {
  /// The widget class name (e.g., 'FarmerRegistrationPage')
  final String className;

  /// The import path for the widget
  final String importPath;

  /// The route path (e.g., '/farmer-registration')
  final String path;

  /// The route name (e.g., 'FarmerRegistration')
  final String name;

  /// Path parameters (e.g., ['id', 'contractId'])
  final List<String> pathParams;

  /// Bloc class name to wrap with, if any
  final String? wrapWithBloc;

  /// Whether to use ServiceLocator for bloc creation
  final bool useServiceLocator;

  /// The extras type for state.extra casting
  final String? extrasType;

  /// The parameter name for extras
  final String extrasParamName;

  /// Shell route group identifier
  final String? shellGroup;

  /// Page transition type
  final PageTransitionType transition;

  /// Whether this is the initial route
  final bool isInitial;

  /// Path parameter to constructor parameter mappings
  final Map<String, String> pathParamMappings;

  /// Constructor parameters extracted from the widget class
  final List<ConstructorParam> constructorParams;

  const RouteConfig({
    required this.className,
    required this.importPath,
    required this.path,
    required this.name,
    this.pathParams = const [],
    this.wrapWithBloc,
    this.useServiceLocator = false,
    this.extrasType,
    this.extrasParamName = 'props',
    this.shellGroup,
    this.transition = PageTransitionType.platform,
    this.isInitial = false,
    this.pathParamMappings = const {},
    this.constructorParams = const [],
  });

  /// The enum value name for AppPages enum.
  ///
  /// Converts class name to camelCase enum value:
  /// - `FarmerRegistrationPage` → `farmerRegistration`
  /// - `SettingsPage` → `settings`
  String get enumValue {
    final withoutSuffix = _removeSuffix(className);
    return _toLowerCamelCase(withoutSuffix);
  }

  /// Whether this route requires a builder with complex logic.
  bool get hasComplexBuilder =>
      wrapWithBloc != null ||
      extrasType != null ||
      pathParams.isNotEmpty ||
      constructorParams.any((p) => !p.hasDefaultValue && p.name != 'key');

  /// Removes common widget suffixes from class name.
  static String _removeSuffix(String name) {
    const suffixes = ['Page', 'Screen', 'View', 'Widget'];
    for (final suffix in suffixes) {
      if (name.endsWith(suffix) && name.length > suffix.length) {
        return name.substring(0, name.length - suffix.length);
      }
    }
    return name;
  }

  /// Converts PascalCase to lowerCamelCase.
  static String _toLowerCamelCase(String name) {
    if (name.isEmpty) return name;
    return name[0].toLowerCase() + name.substring(1);
  }

  /// Converts PascalCase to kebab-case for path.
  static String toKebabCase(String name) {
    final buffer = StringBuffer();
    for (var i = 0; i < name.length; i++) {
      final char = name[i];
      if (char.toUpperCase() == char && char.toLowerCase() != char) {
        if (buffer.isNotEmpty) {
          buffer.write('-');
        }
        buffer.write(char.toLowerCase());
      } else {
        buffer.write(char);
      }
    }
    return buffer.toString();
  }
}

/// Represents a constructor parameter of a page widget.
class ConstructorParam {
  /// Parameter name
  final String name;

  /// Parameter type
  final String type;

  /// Whether the parameter is required
  final bool isRequired;

  /// Whether the parameter has a default value
  final bool hasDefaultValue;

  /// Whether this is a named parameter
  final bool isNamed;

  const ConstructorParam({
    required this.name,
    required this.type,
    this.isRequired = false,
    this.hasDefaultValue = false,
    this.isNamed = true,
  });
}
