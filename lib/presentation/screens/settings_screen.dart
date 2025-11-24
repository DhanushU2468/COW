import 'package:cowcare/presentation/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Notification Preferences'),
            subtitle: const Text('Manage alert notifications'),
            trailing: Switch(
              value: true, // TODO: Add state
              onChanged: (value) {
                // TODO: Update notification prefs
              },
            ),
          ),
          ListTile(
            title: const Text('Units'),
            subtitle: const Text('Temperature: °C'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // TODO: Show unit selection
            },
          ),
          ListTile(
            title: const Text('Farm Profile'),
            subtitle: Text('Farm: ${authState.user?.farmId ?? 'Unknown'}'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // TODO: Edit farm profile
            },
          ),
          const Divider(),
          ListTile(
            title: const Text('Logout'),
            leading: const Icon(Icons.logout, color: Colors.red),
            onTap: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
    );
  }
}
