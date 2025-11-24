import 'package:cowcare/presentation/providers/auth_provider.dart';
import 'package:cowcare/presentation/providers/cow_provider.dart';
import 'package:cowcare/presentation/screens/add_cow_screen.dart';
import 'package:cowcare/presentation/screens/alerts_screen.dart';
import 'package:cowcare/presentation/screens/cow_detail_screen.dart';
import 'package:cowcare/presentation/screens/device_pairing_screen.dart';
import 'package:cowcare/presentation/screens/map_screen.dart';
import 'package:cowcare/presentation/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final cowState = ref.watch(cowProvider);

    final totalCows = cowState.cows.length;
    final cowsWithWarnings = cowState.cows.where((c) => c.status == 'warning').length;
    final cowsOffline = cowState.cows.where((c) => c.status == 'offline').length;
    final avgTemp = cowState.cows.isNotEmpty
        ? cowState.cows.map((c) => c.lastVitals?.temp ?? 0).reduce((a, b) => a + b) / cowState.cows.length
        : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CowCare Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const MapScreen()),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text('CowCare Menu'),
            ),
            ListTile(
              title: const Text('Alerts'),
              leading: const Icon(Icons.notifications),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => AlertsScreen()),
                );
              },
            ),
            ListTile(
              title: const Text('Device Pairing'),
              leading: const Icon(Icons.bluetooth),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => DevicePairingScreen()),
                );
              },
            ),
            ListTile(
              title: const Text('Add Cow'),
              leading: const Icon(Icons.add),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => AddCowScreen()),
                );
              },
            ),
            ListTile(
              title: const Text('Settings'),
              leading: const Icon(Icons.settings),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => SettingsScreen()),
                );
              },
            ),
            ListTile(
              title: const Text('Logout'),
              leading: const Icon(Icons.logout),
              onTap: () {
                Navigator.of(context).pop();
                ref.read(authProvider.notifier).logout();
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome, ${authState.user?.role ?? 'User'}!'),
            const SizedBox(height: 20),
            // Summary Cards
            Row(
              children: [
                _buildSummaryCard('Total Cows', totalCows.toString(), Icons.pets),
                _buildSummaryCard('Warnings', cowsWithWarnings.toString(), Icons.warning),
                _buildSummaryCard('Offline', cowsOffline.toString(), Icons.signal_wifi_off),
                _buildSummaryCard('Avg Temp', '${avgTemp.toStringAsFixed(1)}°C', Icons.thermostat),
              ],
            ),
            const SizedBox(height: 20),
            // Filter Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FilterChip(label: const Text('All'), selected: true, onSelected: (selected) {}),
                FilterChip(label: const Text('Alerts'), selected: false, onSelected: (selected) {}),
                FilterChip(label: const Text('Pregnant'), selected: false, onSelected: (selected) {}),
                FilterChip(label: const Text('Offline'), selected: false, onSelected: (selected) {}),
              ],
            ),
            const SizedBox(height: 20),
            if (cowState.isLoading)
              const CircularProgressIndicator()
            else if (cowState.error != null)
              Text('Error: ${cowState.error}')
            else
              Expanded(
                child: ListView.builder(
                  itemCount: cowState.cows.length,
                  itemBuilder: (context, index) {
                    final cow = cowState.cows[index];
                    return Card(
                      child: ListTile(
                        title: Text(cow.name ?? cow.tag),
                        subtitle: Text('Status: ${cow.status}'),
                        trailing: Text('${cow.lastVitals?.temp ?? 0}°C'),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => CowDetailScreen(cow: cow)),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(cowProvider.notifier).loadCows('f1'),
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(icon, size: 32),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontSize: 12)),
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
