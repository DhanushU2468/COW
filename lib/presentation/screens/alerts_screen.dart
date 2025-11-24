import 'package:cowcare/presentation/providers/cow_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cowState = ref.watch(cowProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerts'),
      ),
      body: ListView.builder(
        itemCount: cowState.alerts.length,
        itemBuilder: (context, index) {
          final alert = cowState.alerts[index];
          return ListTile(
            title: Text(alert.message),
            subtitle: Text('Severity: ${alert.severity}'),
            trailing: alert.acknowledged
                ? const Icon(Icons.check, color: Colors.green)
                : ElevatedButton(
                    onPressed: () {
                      ref.read(cowProvider.notifier).acknowledgeAlert(alert.alertId);
                    },
                    child: const Text('Acknowledge'),
                  ),
          );
        },
      ),
    );
  }
}
