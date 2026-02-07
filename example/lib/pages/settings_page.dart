import 'package:auto_go_router/auto_go_router.dart';
import 'package:flutter/material.dart' hide PageRoute;
import 'package:go_router/go_router.dart';

/// Settings page with simple @PageRoute annotation.
///
/// Generated route:
/// - path: '/settings' (auto-generated from class name)
/// - name: 'Settings' (auto-generated from class name)
@PageRoute()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Account'),
            subtitle: const Text('Manage your account settings'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Notifications'),
            subtitle: const Text('Configure notification preferences'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.security),
            title: const Text('Privacy'),
            subtitle: const Text('Privacy and security settings'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.color_lens),
            title: const Text('Theme'),
            subtitle: const Text('App appearance settings'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.arrow_back),
            title: const Text('Go Back'),
            onTap: () => context.pop(),
          ),
        ],
      ),
    );
  }
}
