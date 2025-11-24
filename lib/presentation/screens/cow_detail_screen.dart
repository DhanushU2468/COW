import 'package:cowcare/domain/models/cow.dart';
import 'package:cowcare/presentation/screens/device_pairing_screen.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CowDetailScreen extends ConsumerStatefulWidget {
  final Cow cow;

  const CowDetailScreen({super.key, required this.cow});

  @override
  ConsumerState<CowDetailScreen> createState() => _CowDetailScreenState();
}

class _CowDetailScreenState extends ConsumerState<CowDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final cow = widget.cow;

    return Scaffold(
      appBar: AppBar(
        title: Text(cow.name ?? cow.tag),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    // Placeholder for cow photo
                    Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey,
                      child: const Icon(Icons.image, size: 40),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Tag: ${cow.tag}', style: Theme.of(context).textTheme.titleMedium),
                          Text('Breed: ${cow.breed ?? 'Unknown'}'),
                          Text('Age: ${cow.ageMonths ?? 0} months'),
                          Chip(
                            label: Text(cow.status),
                            backgroundColor: cow.status == 'normal' ? Colors.green : Colors.red,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Live Vitals
            const Text('Live Vitals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildVitalCard('Temperature', '${cow.lastVitals?.temp ?? 0}°C', Icons.thermostat),
                _buildVitalCard('Heart Rate', '${cow.lastVitals?.hr ?? 0} bpm', Icons.favorite),
                _buildVitalCard('Activity', '${cow.lastVitals?.activity ?? 0}', Icons.directions_run),
              ],
            ),
            const SizedBox(height: 20),

            // Hardware Components
            const Text('Hardware Components', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            cow.hardwareComponents.isNotEmpty
                ? Column(
                    children: cow.hardwareComponents.map((component) {
                      return Card(
                        child: ListTile(
                          leading: Icon(
                            component.type == 'thermometer' ? Icons.thermostat : Icons.device_hub,
                            color: component.status == 'connected' ? Colors.green : Colors.red,
                          ),
                          title: Text(component.type.replaceAll('_', ' ').toUpperCase()),
                          subtitle: Text('Status: ${component.status}'),
                          trailing: Text(component.lastReading ?? 'No data'),
                        ),
                      );
                    }).toList(),
                  )
                : const Text('No hardware components paired.'),
            const SizedBox(height: 20),

            // Hardware Components
            const Text('Hardware Components', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            if (cow.hardwareComponents.isEmpty)
              const Text('No hardware components attached.')
            else
              Column(
                children: cow.hardwareComponents.map((component) {
                  return Card(
                    child: ListTile(
                      title: Text(component.type),
                      subtitle: Text('Status: ${component.status}'),
                      trailing: Text(component.lastReading ?? 'No data'),
                    ),
                  );
                }).toList(),
              ),
            const SizedBox(height: 20),

            // Charts
            const Text('Temperature (24h)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  borderData: FlBorderData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        const FlSpot(0, 38.0),
                        const FlSpot(1, 38.2),
                        const FlSpot(2, 38.5),
                        const FlSpot(3, 38.3),
                        const FlSpot(4, 38.6),
                      ],
                      isCurved: true,
                      color: Colors.red,
                      barWidth: 3,
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // TODO: Acknowledge alert
                  },
                  child: const Text('Acknowledge Alert'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Add note
                  },
                  child: const Text('Add Note'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DevicePairingScreen(),
                      ),
                    );
                  },
                  child: const Text('Pair Device'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVitalCard(String title, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, size: 32),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 12)),
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
