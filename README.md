# Auto Go Router Monorepo

[![pub package](https://img.shields.io/pub/v/auto_go_router.svg)](https://pub.dev/packages/auto_go_router)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Annotation-based route generation for GoRouter. Annotate widgets with `@PageRoute()` to automatically generate route definitions.

## Monorepo Structure

This repository uses [melos](https://melos.invertase.dev/) to manage multiple packages:

```
auto_go_router/
├── melos.yaml                    # Melos configuration
├── pubspec.yaml                  # Root workspace (not published)
├── packages/
│   ├── auto_go_router/           # Annotations package (published)
│   │   ├── lib/
│   │   ├── pubspec.yaml
│   │   └── README.md
│   └── auto_go_router_generator/ # Code generator (published)
│       ├── lib/
│       ├── pubspec.yaml
│       └── README.md
└── example/                      # Example Flutter app
```

## Features

- 🚀 **Zero boilerplate** - Just add `@PageRoute()` to your widget class
- 📍 **Auto-generated paths** - Converts `FarmerRegistrationPage` to `/farmer-registration`
- 🏷️ **Auto-generated names** - Converts `FarmerRegistrationPage` to `FarmerRegistration`
- 🔗 **Path parameters** - Support for `:id` and other path params
- 📦 **Bloc integration** - Automatic `BlocProvider` wrapping
- 🎯 **Type-safe extras** - Generic type parameter for props (`@PageRoute<MyProps>()`)
- 🐚 **Shell routes** - Group pages under navigation shells
- ⚡ **Custom transitions** - Support for fade, slide, and no-transition pages

## Package Structure

This package consists of two parts:

| Package | Description | Dependency Type |
|---------|-------------|-----------------|
| `auto_route` | Annotations and models | `dependencies` |
| `auto_route_generator` | Code generator | `dev_dependencies` |

> **Note:** Both packages are published separately on pub.dev but maintained in a single repository (monorepo pattern). This is the same approach used by popular packages like `freezed`/`freezed_annotation` and `json_serializable`/`json_annotation`.

## Installation

Add both packages to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^14.0.0
  auto_route: ^0.0.1

dev_dependencies:
  build_runner: ^2.4.0
  auto_route_generator: ^0.0.1
```

Then run:

```bash
flutter pub get
```

## Usage

### 1. Annotate your pages

```dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

// Simple page - auto-generated path and name
@PageRoute()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  // ...
}
// Generated: path: '/settings', name: 'Settings'
```

### 2. Run the generator

```bash
dart run build_runner build
```

### 3. Use the generated routes

```dart
import 'routes.auto_route.g.dart';

final router = GoRouter(
  initialLocation: $AppPages.home.routePath,
  routes: $autoRoutes,
);
```

## Annotation Options

### Basic Usage

```dart
@PageRoute()
class SettingsPage extends StatelessWidget {}
// → path: '/settings', name: 'Settings'
```

### Initial Route

```dart
@PageRoute(isInitial: true)
class HomePage extends StatelessWidget {}
// → Will be first in the routes list
```

### Custom Path and Name

```dart
@PageRoute(
  path: '/api/v1/products',
  name: 'ProductList',
)
class ProductListPage extends StatelessWidget {}
```

### Path Parameters

```dart
@PageRoute(
  pathParams: ['id'],
  pathParamMappings: {'id': 'userId'},
)
class ProfilePage extends StatelessWidget {
  final String userId;
  const ProfilePage({required this.userId, super.key});
}
// → path: '/profile/:id'
// → Generated code extracts state.pathParameters['id'] to userId
```

### Type-Safe Extras (Recommended)

Use the generic type parameter for type-safe props:

```dart
class UserDetailsPageProps {
  final String userName;
  final String email;
  const UserDetailsPageProps({required this.userName, required this.email});
}

@PageRoute<UserDetailsPageProps>()
class UserDetailsPage extends StatelessWidget {
  final UserDetailsPageProps props;
  const UserDetailsPage({required this.props, super.key});
}
// → Generated code casts state.extra to UserDetailsPageProps
```

### Bloc Provider Wrapper

```dart
@PageRoute(wrapWithBloc: 'CounterBloc')
class CounterPage extends StatelessWidget {}
// → Wrapped with BlocProvider<CounterBloc>

// With ServiceLocator
@PageRoute(
  wrapWithBloc: 'CounterBloc',
  useServiceLocator: true,
)
class CounterPage extends StatelessWidget {}
// → create: (_) => ServiceLocator.getIt<CounterBloc>()
```

### Page Transitions

```dart
// No transition
@PageRoute(transition: PageTransitionType.none)
class SplashPage extends StatelessWidget {}

// Fade transition
@PageRoute(transition: PageTransitionType.fade)
class FadePage extends StatelessWidget {}

// Slide from right
@PageRoute(transition: PageTransitionType.slideRight)
class SlidePage extends StatelessWidget {}

// Slide from bottom
@PageRoute(transition: PageTransitionType.slideBottom)
class ModalPage extends StatelessWidget {}
```

### Shell Route Groups

```dart
@PageRoute(shellGroup: 'mainNav')
class HomePage extends StatelessWidget {}

@PageRoute(shellGroup: 'mainNav')
class ProfilePage extends StatelessWidget {}
// → Both pages grouped under the same ShellRoute
```

## Generated Output

The generator creates a `routes.auto_route.g.dart` file with:

```dart
// Auto-generated enum
enum $AppPages {
  home,
  settings,
  profile,
  // ...
}

// Extension for path and name
extension $AppPagesExtension on $AppPages {
  String get routePath { ... }
  String get routeName { ... }
  String routePathWithId(String id) { ... }
}

// Generated routes list
final List<RouteBase> $autoRoutes = [
  GoRoute(
    path: $AppPages.home.routePath,
    name: $AppPages.home.routeName,
    builder: (context, state) => const HomePage(),
  ),
  // ...
];
```

## Migration Strategy

You can gradually migrate existing routes:

```dart
final router = GoRouter(
  routes: [
    ...manualRoutes,  // Your existing routes
    ...$autoRoutes,   // Generated routes
  ],
);
```

## Configuration (build.yaml)

Create a `build.yaml` file in your project root to configure the generator:

```yaml
targets:
  $default:
    builders:
      auto_route_generator|auto_route_scanner:
        enabled: true
        generate_for:
          - lib/**/*.dart
      auto_route_generator|auto_route_aggregator:
        enabled: true
```

## Example

See the [example](example/) directory for a complete Flutter app demonstrating all features.

```bash
cd example
flutter pub get
dart run build_runner build
flutter run
```

## Development Setup

### Prerequisites

Install melos globally:

```bash
dart pub global activate melos
```

Add to your PATH (if not already):
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### Bootstrap

```bash
melos bootstrap
```

This will:
- Run `dart pub get` in all packages
- Set up local path overrides for inter-package dependencies

### Run Tests

```bash
melos run test
```

### Analyze

```bash
melos run analyze
```

## Publishing to pub.dev

### Publish Both Packages

Using melos, you can publish both packages with a single command:

```bash
# Dry run first (recommended)
melos publish --dry-run

# Actual publish
melos publish --no-dry-run
```

**Important:** `auto_route` must be published first since `auto_route_generator` depends on it. Melos handles this automatically based on dependency order.

### Manual Publishing

If you prefer to publish manually:

```bash
# 1. Publish auto_route first
cd packages/auto_route
dart pub publish

# 2. Then publish the generator
cd ../auto_route_generator
dart pub publish
```

### Version Compatibility

The generator's `pubspec.yaml` references `auto_route` with a version constraint:

```yaml
# In packages/auto_route_generator/pubspec.yaml
dependencies:
  auto_route: ^0.0.1
```

During local development, melos creates `pubspec_overrides.yaml` to use the local path instead.

## Troubleshooting

### Common Issues

**1. Generated file not found**
```bash
# Clean and rebuild
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

**2. Import conflicts with Flutter's PageRoute**
```dart
// Hide Flutter's PageRoute when importing
import 'package:flutter/material.dart' hide PageRoute;
import 'package:auto_route/auto_route.dart';
```

**3. Enum value naming**
The generator automatically sanitizes route names for valid Dart identifiers:
- `'HOME sweet'` → `homeSweet`
- `'User Profile'` → `userProfile`
- `'my-page_name'` → `myPageName`

## Contributing

Contributions are welcome! Please read our contributing guidelines before submitting PRs.

## License

MIT License
