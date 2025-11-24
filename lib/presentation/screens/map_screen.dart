import 'package:cowcare/presentation/providers/cow_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cowState = ref.watch(cowProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cow Locations'),
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(12.3456, 77.1234),
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.cowcare',
          ),
          MarkerLayer(
            markers: cowState.cows.where((cow) => cow.location != null).map((cow) {
              return Marker(
                point: LatLng(cow.location!.lat, cow.location!.lon),
                width: 80.0,
                height: 80.0,
                child: GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(cow.name ?? cow.tag),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Tag: ${cow.tag}'),
                            Text('Status: ${cow.status}'),
                            Text('Temp: ${cow.lastVitals?.temp ?? 0}°C'),
                            Text('Heart Rate: ${cow.lastVitals?.hr ?? 0} bpm'),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Close'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              // Navigate to cow detail
                              // TODO: Implement navigation to cow detail
                            },
                            child: const Text('View Details'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 40.0,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
