import 'package:auto_go_router/auto_go_router.dart';
import 'package:flutter/material.dart' hide PageRoute;
import 'package:go_router/go_router.dart';

/// Props class for passing data via state.extra
class UserDetailsPageProps {
  final String userName;
  final String email;

  const UserDetailsPageProps({
    this.userName = 'Guest',
    this.email = 'guest@example.com',
  });
}

/// User details page demonstrating extras type via generic parameter.
///
/// Generated route:
/// - path: '/user-details'
/// - name: 'UserDetails'
///
/// The generic type `<UserDetailsPageProps>` tells the generator to cast
/// `state.extra` to this type and pass it to the constructor.
@PageRoute<UserDetailsPageProps>()
class UserDetailsPage extends StatelessWidget {
  /// The props passed via state.extra
  final UserDetailsPageProps props;

  const UserDetailsPage({required this.props, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          child: Icon(Icons.person, size: 30),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              props.userName,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text(
                              props.email,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'This page receives data via state.extra',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            Text(
              'The @Page annotation with extrasType generates:\n\n'
              "final props = state.extra as UserDetailsPageProps;\n"
              "return UserDetailsPage(props: props);",
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Go Back'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
