import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Import generated routes
import 'routes.auto_go_router.g.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Auto Route Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

// Using generated routes from @PageRoute annotations
final _router = GoRouter(
  initialLocation: $AppPages.homeSweet.routePath,
  routes: $autoRoutes,
);
