import 'package:meta/meta.dart';

/// Defines the page transition type for route navigation.
enum PageTransitionType {
  /// Default platform transition
  platform,

  /// No transition animation
  none,

  /// Fade transition
  fade,

  /// Slide from right transition
  slideRight,

  /// Slide from bottom transition
  slideBottom,
}

/// Annotation to mark a widget as a routable page.
///
/// When a widget class is annotated with `@PageRoute()`, the `auto_go_router_generator`
/// will include it in the generated routes list.
///
/// ## Basic Usage
///
/// ```dart
/// @PageRoute()
/// class SettingsPage extends StatelessWidget {
///   const SettingsPage({super.key});
///   // ...
/// }
/// ```
///
/// This generates:
/// - Route path: `/settings`
/// - Route name: `Settings`
///
/// ## With Extras Type (Generic)
///
/// ```dart
/// class UserDetailsPageProps {
///   final String userName;
///   final String email;
///   const UserDetailsPageProps({required this.userName, required this.email});
/// }
///
/// @PageRoute<UserDetailsPageProps>()
/// class UserDetailsPage extends StatelessWidget {
///   final UserDetailsPageProps props;
///   const UserDetailsPage({required this.props, super.key});
/// }
/// ```
///
/// The generic type `T` specifies the type for `state.extra` casting.
/// The page widget must have a constructor parameter named `props` (or custom name
/// via `extrasParamName`) of type `T`.
///
/// ## Custom Path and Name
///
/// ```dart
/// @PageRoute(
///   path: '/custom/deep/path',
///   name: 'CustomDeepPage',
/// )
/// class MyCustomPage extends StatelessWidget {}
/// ```
///
/// ## Path Parameters
///
/// ```dart
/// @PageRoute(pathParams: ['id'])
/// class FarmerProfilePage extends StatelessWidget {
///   final String id;
///   const FarmerProfilePage({required this.id, super.key});
/// }
/// ```
///
/// Generates path: `/farmer-profile/:id`
///
/// ## With BlocProvider
///
/// ```dart
/// @PageRoute(wrapWithBloc: 'FarmerBloc')
/// class FarmerRegistrationPage extends StatelessWidget {}
/// ```
///
/// ## Shell Route Groups
///
/// ```dart
/// @PageRoute(shellGroup: 'mainNav')
/// class HomePage extends StatelessWidget {}
/// ```
@immutable
class PageRoute<T> {
  /// The route path for this page.
  ///
  /// If not provided, it will be auto-generated from the widget class name:
  /// - `FarmerRegistrationPage` → `/farmer-registration`
  /// - `SettingsPage` → `/settings`
  /// - `MyCustomWidget` → `/my-custom`
  ///
  /// The generator removes common suffixes like 'Page', 'Screen', 'View', 'Widget'.
  final String? path;

  /// The route name used for named navigation.
  ///
  /// If not provided, it will be derived from the widget class name:
  /// - `FarmerRegistrationPage` → `FarmerRegistration`
  /// - `SettingsPage` → `Settings`
  final String? name;

  /// Path parameters to include in the route path.
  ///
  /// For example, `['id']` will generate a path like `/farmer-profile/:id`.
  /// Multiple parameters like `['userId', 'postId']` will generate
  /// `/some-page/:userId/:postId`.
  final List<String> pathParams;

  /// The name of the Bloc class to wrap this page with.
  ///
  /// When specified, the generated route will wrap the page widget
  /// with a `BlocProvider<T>` where T is the specified bloc type.
  ///
  /// Example: `wrapWithBloc: 'FarmerBloc'`
  ///
  /// Generates:
  /// ```dart
  /// builder: (context, state) {
  ///   return BlocProvider(
  ///     create: (context) => FarmerBloc(),
  ///     child: FarmerRegistrationPage(),
  ///   );
  /// }
  /// ```
  final String? wrapWithBloc;

  /// Whether to use ServiceLocator.getIt<T>() for bloc creation.
  ///
  /// When true and `wrapWithBloc` is specified, the generator will use:
  /// ```dart
  /// create: (_) => ServiceLocator.getIt(FarmerBloc)
  /// ```
  ///
  /// When false (default), it will use:
  /// ```dart
  /// create: (context) => FarmerBloc()
  /// ```
  final bool useServiceLocator;

  /// The type name for `state.extra` casting (string-based, deprecated).
  ///
  /// **Prefer using the generic type parameter instead:**
  /// ```dart
  /// @PageRoute<MyPropsType>()
  /// ```
  ///
  /// When specified, the generator will cast `state.extra` to this type
  /// and pass it to the page constructor.
  ///
  /// Example: `extrasType: 'ManageContractPageProps'`
  ///
  /// Generates:
  /// ```dart
  /// builder: (context, state) {
  ///   final props = state.extra as ManageContractPageProps;
  ///   return ManageContractPage(props: props);
  /// }
  /// ```
  @Deprecated('Use generic type parameter instead: @PageRoute<MyPropsType>()')
  final String? extrasType;

  /// The parameter name to use for extras.
  ///
  /// Defaults to 'props' if not specified.
  /// Used with `extrasType` to determine the constructor parameter name.
  final String extrasParamName;

  /// Shell route group identifier.
  ///
  /// Pages with the same `shellGroup` will be grouped under a common
  /// ShellRoute with the specified navigation wrapper.
  ///
  /// Example: `shellGroup: 'mainNav'`
  final String? shellGroup;

  /// The page transition type.
  ///
  /// Controls how the page animates when navigating to it.
  final PageTransitionType transition;

  /// Whether this page is the initial/default route.
  ///
  /// Only one page should have `isInitial: true`.
  final bool isInitial;

  /// Constructor parameter mappings from path parameters.
  ///
  /// Maps path parameter names to constructor parameter names if they differ.
  ///
  /// Example: `pathParamMappings: {'id': 'farmerId'}`
  ///
  /// When path is `/farmer/:id`, the generator will use:
  /// ```dart
  /// FarmerPage(farmerId: state.pathParameters['id']!)
  /// ```
  final Map<String, String> pathParamMappings;

  /// Creates a [PageRoute] annotation.
  ///
  /// All parameters are optional. When not specified, values are
  /// auto-generated from the widget class name.
  const PageRoute({
    this.path,
    this.name,
    this.pathParams = const [],
    this.wrapWithBloc,
    this.useServiceLocator = false,
    this.extrasType,
    this.extrasParamName = 'props',
    this.shellGroup,
    this.transition = PageTransitionType.platform,
    this.isInitial = false,
    this.pathParamMappings = const {},
  });
}

/// Shorthand annotation for pages with no transition.
///
/// Equivalent to `@PageRoute(transition: PageTransitionType.none)`
const noTransitionPage = PageRoute(transition: PageTransitionType.none);

/// Shorthand annotation for the initial/home page.
///
/// Equivalent to `@PageRoute(isInitial: true)`
const initialPage = PageRoute(isInitial: true);
