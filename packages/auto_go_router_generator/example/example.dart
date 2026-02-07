/// Example usage of auto_go_router_generator
///
/// This package is a code generator that works with the `auto_go_router` package.
/// It automatically generates GoRouter route definitions from `@PageRoute` annotations.
///
/// ## Setup
///
/// 1. Add dependencies to your `pubspec.yaml`:
///
/// ```yaml
/// dependencies:
///   auto_go_router: ^0.0.1
///   go_router: ^14.0.0
///
/// dev_dependencies:
///   build_runner: ^2.4.0
///   auto_go_router_generator: ^0.0.1
/// ```
///
/// 2. Create a `build.yaml` in your project root:
///
/// ```yaml
/// targets:
///   $default:
///     builders:
///       auto_go_router_generator|page_scanner:
///         enabled: true
///         generate_for:
///           - lib/**/*.dart
///       auto_go_router_generator|route_aggregator:
///         enabled: true
///         generate_for:
///           - lib/$lib$
/// ```
///
/// 3. Annotate your page widgets:
///
/// ```dart
/// import 'package:auto_go_router/auto_go_router.dart';
/// import 'package:flutter/material.dart';
///
/// @PageRoute(isInitial: true)
/// class HomePage extends StatelessWidget {
///   const HomePage({super.key});
///
///   @override
///   Widget build(BuildContext context) {
///     return Scaffold(
///       appBar: AppBar(title: const Text('Home')),
///       body: const Center(child: Text('Welcome!')),
///     );
///   }
/// }
///
/// @PageRoute(pathParams: ['id'])
/// class ProfilePage extends StatelessWidget {
///   final String id;
///   const ProfilePage({super.key, required this.id});
///
///   @override
///   Widget build(BuildContext context) {
///     return Scaffold(
///       appBar: AppBar(title: Text('Profile $id')),
///       body: Center(child: Text('User ID: $id')),
///     );
///   }
/// }
/// ```
///
/// 4. Run the generator:
///
/// ```bash
/// dart run build_runner build
/// ```
///
/// 5. Use the generated routes in your app:
///
/// ```dart
/// import 'routes.auto_go_router.g.dart';
///
/// final router = GoRouter(routes: $autoRoutes);
/// ```
library;
