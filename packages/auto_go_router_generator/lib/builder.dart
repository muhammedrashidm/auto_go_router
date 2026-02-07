import 'package:build/build.dart';

import 'src/page_scanner.dart';
import 'src/route_aggregator.dart';

/// Builder factory for the page annotation scanner.
///
/// This builder scans individual Dart files for @PageRoute annotations
/// and outputs JSON metadata files to cache.
Builder autoRouteScannerBuilder(BuilderOptions options) => PageScannerBuilder();

/// Builder factory for the route aggregator.
///
/// This builder collects all the JSON metadata files and generates
/// the final routes file.
Builder autoRouteAggregatorBuilder(BuilderOptions options) =>
    RouteAggregatorBuilder();
