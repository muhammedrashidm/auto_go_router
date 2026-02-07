import 'package:auto_go_router/auto_go_router.dart';
import 'package:flutter/material.dart' hide PageRoute;
import 'package:go_router/go_router.dart';

/// Profile page demonstrating path parameters.
///
/// Generated route:
/// - path: '/profile/:id' (with path parameter)
/// - name: 'Profile'
///
/// The `pathParams: ['id']` tells the generator to include `:id` in the path.
/// The `pathParamMappings` maps the path param 'id' to the constructor param 'userId'.
@PageRoute(pathParams: ['id'], pathParamMappings: {'id': 'userId'})
class ProfilePage extends StatelessWidget {
  /// The user ID from the path parameter
  final String userId;

  const ProfilePage({required this.userId, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 24),
            Text(
              'User Profile',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'User ID: $userId',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
