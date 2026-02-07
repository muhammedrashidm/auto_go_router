# Auto Route Generator

[![pub package](https://img.shields.io/pub/v/auto_go_router_generator.svg)](https://pub.dev/packages/auto_go_router_generator)

Code generator for the [auto_go_router](https://pub.dev/packages/auto_go_router) package. Generates GoRouter routes from `@PageRoute` annotations.

## Installation

This package should be added as a **dev dependency** alongside the `auto_go_router` package:

```yaml
dependencies:
  auto_go_router: ^0.0.1

dev_dependencies:
  build_runner: ^2.4.0
  auto_go_router_generator: ^0.0.1
```

## Usage

See the main [auto_go_router](https://pub.dev/packages/auto_go_router) package for complete documentation.

### Quick Start

1. Add `@PageRoute()` annotations to your page widgets
2. Run the generator:

```bash
dart run build_runner build
```

3. Import and use the generated routes:

```dart
import 'routes.auto_go_router.g.dart';

final router = GoRouter(routes: $autoRoutes);
```

## How It Works

This generator consists of two builders:

### 1. Page Scanner (`auto_go_router_scanner`)
Scans all Dart files for `@PageRoute` annotations and extracts metadata into JSON cache files.

### 2. Route Aggregator (`auto_go_router_aggregator`)
Combines all scanned metadata and generates the final `routes.auto_go_router.g.dart` file containing:
- `$AppPages` enum with all route identifiers
- `$AppPagesExtension` with `routePath` and `routeName` getters
- `$autoRoutes` list of `GoRoute` definitions

## Configuration

Create a `build.yaml` in your project:

```yaml
targets:
  $default:
    builders:
      auto_go_router_generator|auto_go_router_scanner:
        enabled: true
        generate_for:
          - lib/**/*.dart
      auto_go_router_generator|auto_go_router_aggregator:
        enabled: true
```

## Related Packages

- [auto_go_router](https://pub.dev/packages/auto_go_router) - The annotation package (required dependency)
- [go_router](https://pub.dev/packages/go_router) - The routing package this generator targets

## License

MIT License
