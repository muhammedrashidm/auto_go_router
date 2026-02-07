import 'package:auto_go_router/auto_go_router.dart';
import 'package:example/pages/test_page.dart';
import 'package:example/routes.auto_go_router.g.dart';
import 'package:flutter/material.dart' hide PageRoute;
import 'package:go_router/go_router.dart';

import 'user_details_page.dart';

/// Simple home page with @Page annotation.
///
/// Generated route:
/// - path: '/home'
/// - name: 'Home'
@PageRoute(isInitial: true,name: 'HOME sweet')
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Auto Route Example!',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.push('/settings'),
              child: const Text('Go to Settings'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.push('/profile/user123'),
              child: const Text('View Profile (user123)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed:
                  () => context.push(
                    '/user-details',
                    extra: const UserDetailsPageProps(
                      userName: 'John Doe',
                      email: 'john@example.com',
                    ),
                  ),
              child: const Text('View User Details'),
            ),

                 ElevatedButton(
              onPressed:
                  () => context.push(
                    $AppPages.test.routePath,
                  extra:  TestPageProps(title: 'Dynemic title'),
                  ),
              child: const Text('View Test Page'),
            ),
          ],
        ),
      ),
    );
  }
}

