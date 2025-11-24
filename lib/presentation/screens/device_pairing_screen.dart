import 'package:cowcare/data/ble_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class DevicePairingScreen extends StatefulWidget {
  const DevicePairingScreen({Key? key}) : super(key: key);

  @override
  _DevicePairingScreenState createState() => _DevicePairingScreenState();
}

class _DevicePairingScreenState extends State<DevicePairingScreen> {
  final BleService _bleService = BleService();
  List<ScanResult> _scanResults = [];
  List<BluetoothDevice> _pairedDevices = [];
  bool _isScanning = false;

  Future<void> _scanForDevices() async {
    setState(() {
      _isScanning = true;
      _scanResults = [];
    });
    try {
      List<ScanResult> results = await _bleService.scanForDevices();
      setState(() {
        _scanResults = results;
        _isScanning = false;
      });
    } on UnsupportedError catch (e) {
      setState(() {
        _isScanning = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('BLE not supported on this platform: ${e.message}')),
      );
    } catch (e) {
      setState(() {
        _isScanning = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error scanning: $e')),
      );
    }
  }

  Future<void> _pairDevice(BluetoothDevice device) async {
    try {
      await _bleService.connectToDevice(device);
      setState(() {
        _pairedDevices.add(device);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Paired with ${device.name}')),
      );
      // Start receiving temperature updates
      _bleService.subscribeToTemperatureUpdates(device, (temperature) {
        // TODO: Send temperature to backend or update cow vitals
        print('Temperature update: $temperature°C');
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error pairing: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Device Pairing'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: _isScanning ? const CircularProgressIndicator() : const Icon(Icons.bluetooth_searching),
              label: Text(_isScanning ? 'Scanning...' : 'Scan for Devices (BLE)'),
              onPressed: _isScanning ? null : _scanForDevices,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Manual Tag Entry',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                // TODO: Implement manual tag pairing
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Manual tag "$value" pairing not implemented yet')),
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Scan QR Code'),
              onPressed: () {
                // TODO: Implement QR code scanning
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('QR scan not implemented yet')),
                );
              },
            ),
            const SizedBox(height: 32),
            const Text(
              'Scanned Devices',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _scanResults.length,
                itemBuilder: (context, index) {
                  ScanResult result = _scanResults[index];
                  return ListTile(
                    title: Text(result.device.name.isNotEmpty ? result.device.name : 'Unknown Device'),
                    subtitle: Text(result.device.id.toString()),
                    trailing: ElevatedButton(
                      child: const Text('Pair'),
                      onPressed: () => _pairDevice(result.device),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Paired Devices',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _pairedDevices.length,
                itemBuilder: (context, index) {
                  BluetoothDevice device = _pairedDevices[index];
                  return ListTile(
                    title: Text(device.name.isNotEmpty ? device.name : 'Unknown Device'),
                    subtitle: Text(device.id.toString()),
                    trailing: const Icon(Icons.check_circle, color: Colors.green),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
