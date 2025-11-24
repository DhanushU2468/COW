import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BleService {
  static const String thermometerServiceUUID = '00001809-0000-1000-8000-00805f9b34fb';
  static const String temperatureCharacteristicUUID = '00002a1c-0000-1000-8000-00805f9b34fb';

  Future<List<ScanResult>> scanForDevices() async {
    if (kIsWeb) {
      throw UnsupportedError('BLE scanning is not supported on web platform');
    }
    List<ScanResult> results = [];
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));
    FlutterBluePlus.scanResults.listen((scanResults) {
      results = scanResults;
    });
    await Future.delayed(const Duration(seconds: 4));
    FlutterBluePlus.stopScan();
    return results;
  }

  Future<void> connectToDevice(BluetoothDevice device) async {
    if (kIsWeb) {
      throw UnsupportedError('BLE connection is not supported on web platform');
    }
    await device.connect();
  }

  Future<void> disconnectFromDevice(BluetoothDevice device) async {
    if (kIsWeb) {
      return; // No-op on web
    }
    await device.disconnect();
  }

  Future<double?> readTemperature(BluetoothDevice device) async {
    if (kIsWeb) {
      return null; // Not supported on web
    }
    List<BluetoothService> services = await device.discoverServices();
    for (BluetoothService service in services) {
      if (service.uuid.toString() == thermometerServiceUUID) {
        for (BluetoothCharacteristic characteristic in service.characteristics) {
          if (characteristic.uuid.toString() == temperatureCharacteristicUUID) {
            List<int> value = await characteristic.read();
            // Parse temperature from value (assuming IEEE 11073-20601 format)
            if (value.length >= 5) {
              int tempInt = (value[4] << 8) | value[3];
              double temperature = tempInt / 100.0;
              return temperature;
            }
          }
        }
      }
    }
    return null;
  }

  Future<void> subscribeToTemperatureUpdates(BluetoothDevice device, Function(double) onTemperatureUpdate) async {
    if (kIsWeb) {
      return; // No-op on web
    }
    List<BluetoothService> services = await device.discoverServices();
    for (BluetoothService service in services) {
      if (service.uuid.toString() == thermometerServiceUUID) {
        for (BluetoothCharacteristic characteristic in service.characteristics) {
          if (characteristic.uuid.toString() == temperatureCharacteristicUUID) {
            await characteristic.setNotifyValue(true);
            characteristic.value.listen((value) {
              if (value.length >= 5) {
                int tempInt = (value[4] << 8) | value[3];
                double temperature = tempInt / 100.0;
                onTemperatureUpdate(temperature);
              }
            });
          }
        }
      }
    }
  }
}
