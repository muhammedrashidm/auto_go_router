// GENERATED CODE - DO NOT MODIFY BY HAND
// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// ignore_for_file: type=lint, unused_import

import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:example/pages/product_list_page.dart';
import 'package:example/pages/splash_page.dart';
import 'package:example/pages/user_details_page.dart';
import 'package:example/pages/home_page.dart';
import 'package:example/pages/counter_page.dart';
import 'package:example/pages/test_page.dart';
import 'package:example/pages/settings_page.dart';
import 'package:example/pages/profile_page.dart';

/// Auto-generated enum of all @Page annotated routes.
enum $AppPages {
  homeSweet,
  counter,
  productList,
  profile,
  settings,
  splash,
  test,
  userDetails,
}

/// Extension providing route path and name for each page.
extension $AppPagesExtension on $AppPages {
  /// The route path for this page.
  String get routePath {
    switch (this) {
      case $AppPages.homeSweet:
        return '/home';
      case $AppPages.counter:
        return '/counter';
      case $AppPages.productList:
        return '/api/v1/products';
      case $AppPages.profile:
        return '/profile/:id';
      case $AppPages.settings:
        return '/settings';
      case $AppPages.splash:
        return '/splash';
      case $AppPages.test:
        return '/test';
      case $AppPages.userDetails:
        return '/user-details';
    }
  }

  /// The route name for this page.
  String get routeName {
    switch (this) {
      case $AppPages.homeSweet:
        return 'HOME sweet';
      case $AppPages.counter:
        return 'Counter';
      case $AppPages.productList:
        return 'ProductList';
      case $AppPages.profile:
        return 'Profile';
      case $AppPages.settings:
        return 'Settings';
      case $AppPages.splash:
        return 'Splash';
      case $AppPages.test:
        return 'Test';
      case $AppPages.userDetails:
        return 'UserDetails';
    }
  }

  /// Returns the path with the given id substituted.
  String routePathWithId(String id) {
    if (routePath.contains(':id')) {
      return routePath.replaceAll(':id', id);
    }
    return routePath;
  }
}

/// Auto-generated list of all @Page annotated routes.
final List<RouteBase> $autoRoutes = [
  GoRoute(
    path: $AppPages.homeSweet.routePath,
    name: $AppPages.homeSweet.routeName,
    builder: (context, state) => const HomePage(),
  ),
  GoRoute(
    path: $AppPages.counter.routePath,
    name: $AppPages.counter.routeName,
    builder: (context, state) {
      return BlocProvider(
        create: (context) => CounterBloc(),
        child: CounterPage(
        ),
      );
    },
  ),
  GoRoute(
    path: $AppPages.productList.routePath,
    name: $AppPages.productList.routeName,
    builder: (context, state) => const ProductListPage(),
  ),
  GoRoute(
    path: $AppPages.profile.routePath,
    name: $AppPages.profile.routeName,
    builder: (context, state) {
      final userId = state.pathParameters['id'] ?? '';
      return ProfilePage(
        userId: userId,
      );
    },
  ),
  GoRoute(
    path: $AppPages.settings.routePath,
    name: $AppPages.settings.routeName,
    builder: (context, state) => const SettingsPage(),
  ),
  GoRoute(
    path: $AppPages.splash.routePath,
    name: $AppPages.splash.routeName,
    pageBuilder: (context, state) => NoTransitionPage(
      child: const SplashPage(),
    ),
  ),
  GoRoute(
    path: $AppPages.test.routePath,
    name: $AppPages.test.routeName,
    builder: (context, state) {
      final props = state.extra as TestPageProps;
      return TestPage(
        props: props,
      );
    },
  ),
  GoRoute(
    path: $AppPages.userDetails.routePath,
    name: $AppPages.userDetails.routeName,
    builder: (context, state) {
      final props = state.extra as UserDetailsPageProps;
      return UserDetailsPage(
        props: props,
      );
    },
  ),
];
