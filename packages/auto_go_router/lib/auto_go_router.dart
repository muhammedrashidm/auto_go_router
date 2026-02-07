/// Annotation-based route generation for GoRouter.
///
/// This library provides the `@Page` annotation that can be used to mark
/// widget classes as routable pages. When combined with the `auto_go_router_generator`
/// package and `build_runner`, it automatically generates:
///
/// - An `AppPages` enum with all annotated pages
/// - Extension methods for `routePath` and `routeName`
/// - A `List<RouteBase>` containing all GoRoute definitions
///
/// ## Usage
///
/// 1. Add the annotation to your page widgets:
///
/// ```dart
/// import 'package:auto_go_router/auto_go_router.dart';
///
/// @Page()
/// class SettingsPage extends StatelessWidget {
///   const SettingsPage({super.key});
///   // ...
/// }
/// ```
///
/// 2. Run the generator:
///
/// ```bash
/// dart run build_runner build
/// ```
///
/// 3. Import and use the generated routes:
///
/// ```dart
/// import 'routes.auto_go_router.g.dart';
///
/// final router = GoRouter(routes: $autoRoutes);
/// ```
///
/// ## Annotation Options
///
/// - `path`: Custom route path (auto-generated if not specified)
/// - `name`: Custom route name (auto-generated if not specified)
/// - `pathParams`: List of path parameters (e.g., `['id']`)
/// - `wrapWithBloc`: Bloc class name to wrap with BlocProvider
/// - `useServiceLocator`: Use `ServiceLocator.getIt` for bloc creation
/// - `extrasType`: Type for state.extra casting
/// - `shellGroup`: Group pages under a ShellRoute
/// - `transition`: Page transition type
///
/// See [Page] for full documentation.
library;

export 'src/annotations/page.dart';
export 'src/models/route_config.dart';
