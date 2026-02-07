import 'dart:async';
import 'dart:convert';

import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:auto_go_router/auto_go_router.dart';
import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';

/// Builder that scans Dart files for @PageRoute annotations
/// and outputs JSON metadata to cache.
class PageScannerBuilder implements Builder {
  static const _pageRouteChecker = TypeChecker.fromRuntime(PageRoute);

  @override
  Map<String, List<String>> get buildExtensions => {
    '.dart': ['.auto_go_router.json'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final resolver = buildStep.resolver;
    if (!await resolver.isLibrary(buildStep.inputId)) {
      return;
    }

    final library = await resolver.libraryFor(buildStep.inputId);
    final configs = <Map<String, dynamic>>[];

    for (final element in library.topLevelElements) {
      if (element is ClassElement) {
        // Find the @PageRoute annotation with its type argument
        final annotationInfo = _findPageRouteAnnotation(element);
        if (annotationInfo != null) {
          final config = _parseAnnotation(
            element,
            annotationInfo.reader,
            annotationInfo.genericType,
            buildStep,
          );
          configs.add(config);
        }
      }
    }

    if (configs.isEmpty) {
      return;
    }

    final outputId = buildStep.inputId.changeExtension('.auto_go_router.json');
    await buildStep.writeAsString(outputId, jsonEncode(configs));
  }

  /// Finds the @PageRoute annotation and extracts its generic type argument.
  _AnnotationInfo? _findPageRouteAnnotation(ClassElement element) {
    for (final metadata in element.metadata) {
      final annotationValue = metadata.computeConstantValue();
      if (annotationValue == null) continue;

      final annotationType = annotationValue.type;
      if (annotationType == null) continue;

      // Check if this is a PageRoute annotation
      if (_pageRouteChecker.isExactlyType(annotationType)) {
        final reader = ConstantReader(annotationValue);
        
        // Extract generic type argument from the annotation type
        String? genericType;
        if (annotationType is ParameterizedType) {
          final typeArgs = annotationType.typeArguments;
          if (typeArgs.isNotEmpty) {
            final typeArg = typeArgs.first;
            // Check if it's not dynamic (meaning a type was specified)
            if (typeArg is! DynamicType) {
              genericType = typeArg.getDisplayString(withNullability: true);
            }
          }
        }
        
        return _AnnotationInfo(reader: reader, genericType: genericType);
      }
    }
    return null;
  }

  Map<String, dynamic> _parseAnnotation(
    ClassElement element,
    ConstantReader annotation,
    String? genericExtrasType,
    BuildStep buildStep,
  ) {
    final className = element.name;

    // Parse annotation values
    final path = annotation.peek('path')?.stringValue;
    final name = annotation.peek('name')?.stringValue;
    final pathParams =
        annotation
            .peek('pathParams')
            ?.listValue
            .map((e) => e.toStringValue()!)
            .toList() ??
        [];
    final wrapWithBloc = annotation.peek('wrapWithBloc')?.stringValue;
    final useServiceLocator =
        annotation.peek('useServiceLocator')?.boolValue ?? false;
    // Use generic type if provided, otherwise fall back to string-based extrasType
    final extrasTypeFromAnnotation = annotation.peek('extrasType')?.stringValue;
    final extrasType = genericExtrasType ?? extrasTypeFromAnnotation;
    final extrasParamName =
        annotation.peek('extrasParamName')?.stringValue ?? 'props';
    final shellGroup = annotation.peek('shellGroup')?.stringValue;
    final transitionIndex =
        annotation
            .peek('transition')
            ?.objectValue
            .getField('index')
            ?.toIntValue() ??
        0;
    final isInitial = annotation.peek('isInitial')?.boolValue ?? false;
    final pathParamMappings = _parsePathParamMappings(annotation);

    // Generate path if not specified
    final generatedPath = path ?? _generatePath(className, pathParams);
    final generatedName = name ?? _generateName(className);

    // Get constructor parameters
    final constructorParams = _extractConstructorParams(element);

    // Get the import path
    final importPath = buildStep.inputId.uri.toString();

    return {
      'className': className,
      'importPath': importPath,
      'path': generatedPath,
      'name': generatedName,
      'pathParams': pathParams,
      'wrapWithBloc': wrapWithBloc,
      'useServiceLocator': useServiceLocator,
      'extrasType': extrasType,
      'extrasParamName': extrasParamName,
      'shellGroup': shellGroup,
      'transition': transitionIndex,
      'isInitial': isInitial,
      'pathParamMappings': pathParamMappings,
      'constructorParams': constructorParams,
    };
  }

  Map<String, String> _parsePathParamMappings(ConstantReader annotation) {
    final mappingsReader = annotation.peek('pathParamMappings');
    if (mappingsReader == null || mappingsReader.isNull) {
      return {};
    }
    final map = <String, String>{};
    final mapValue = mappingsReader.mapValue;
    for (final entry in mapValue.entries) {
      final key = entry.key?.toStringValue();
      final value = entry.value?.toStringValue();
      if (key != null && value != null) {
        map[key] = value;
      }
    }
    return map;
  }

  String _generatePath(String className, List<String> pathParams) {
    final baseName = _removeSuffix(className);
    final kebabPath = _toKebabCase(baseName);
    final path = '/$kebabPath';

    if (pathParams.isEmpty) {
      return path;
    }

    final paramsSuffix = pathParams.map((p) => ':$p').join('/');
    return '$path/$paramsSuffix';
  }

  String _generateName(String className) {
    return _removeSuffix(className);
  }

  String _removeSuffix(String name) {
    const suffixes = ['Page', 'Screen', 'View', 'Widget'];
    for (final suffix in suffixes) {
      if (name.endsWith(suffix) && name.length > suffix.length) {
        return name.substring(0, name.length - suffix.length);
      }
    }
    return name;
  }

  String _toKebabCase(String name) {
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

  List<Map<String, dynamic>> _extractConstructorParams(ClassElement element) {
    final constructor = element.unnamedConstructor;
    if (constructor == null) {
      return [];
    }

    return constructor.parameters.map((param) {
      return {
        'name': param.name,
        'type': param.type.getDisplayString(withNullability: true),
        'isRequired': param.isRequired,
        'hasDefaultValue': param.hasDefaultValue,
        'isNamed': param.isNamed,
      };
    }).toList();
  }
}

/// Helper class to hold annotation info with its generic type.
class _AnnotationInfo {
  final ConstantReader reader;
  final String? genericType;

  _AnnotationInfo({required this.reader, this.genericType});
}
