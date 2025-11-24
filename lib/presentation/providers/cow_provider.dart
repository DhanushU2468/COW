import 'package:cowcare/domain/models/alert.dart';
import 'package:cowcare/domain/models/cow.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CowState {
  final List<Cow> cows;
  final List<Alert> alerts;
  final bool isLoading;
  final String? error;

  CowState({
    this.cows = const [],
    this.alerts = const [],
    this.isLoading = false,
    this.error,
  });

  CowState copyWith({
    List<Cow>? cows,
    List<Alert>? alerts,
    bool? isLoading,
    String? error,
  }) {
    return CowState(
      cows: cows ?? this.cows,
      alerts: alerts ?? this.alerts,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class CowNotifier extends StateNotifier<CowState> {
  CowNotifier() : super(CowState());

  Future<void> loadCows(String farmId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      // TODO: Call actual API
      // For now, mock data
      await Future.delayed(const Duration(seconds: 1));
      final cows = [
        Cow(
          id: 'cow-001',
          tag: 'EID123',
          name: 'Bessie',
          breed: 'Holstein',
          ageMonths: 36,
          status: 'normal',
          lastSeen: DateTime.now().subtract(const Duration(minutes: 10)),
          lastVitals: Vitals(
            temp: 38.6,
            hr: 72,
            activity: 0.45,
            ts: DateTime.now().subtract(const Duration(minutes: 10)),
          ),
          location: Location(lat: 12.3456, lon: 77.1234),
          hardwareComponents: [
            HardwareComponent(
              id: 'hw-001',
              type: 'thermometer',
              status: 'connected',
              lastReading: '38.5°C',
            ),
          ],
        ),
        // Add more cows
      ];
      final alerts = [
        Alert(
          alertId: 'a1',
          cowId: 'cow-001',
          severity: 'warning',
          message: 'High temperature detected',
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        ),
      ];
      state = state.copyWith(cows: cows, alerts: alerts, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<List<Vitals>> getVitals(String cowId, DateTime from, DateTime to) async {
    // TODO: Call actual API
    // Mock data
    final vitals = <Vitals>[];
    final now = DateTime.now();
    for (int i = 0; i < 24; i++) {
      vitals.add(Vitals(
        temp: 37.5 + (i % 5) * 0.2,
        hr: 70 + (i % 10),
        activity: 0.3 + (i % 3) * 0.1,
        ts: now.subtract(Duration(hours: i)),
      ));
    }
    return vitals.where((v) => v.ts.isAfter(from) && v.ts.isBefore(to)).toList();
  }

  Future<void> acknowledgeAlert(String alertId) async {
    // TODO: Call actual API
    await Future.delayed(const Duration(milliseconds: 500));
    final updatedAlerts = state.alerts.map((alert) {
      if (alert.alertId == alertId) {
        return Alert(
          alertId: alert.alertId,
          cowId: alert.cowId,
          severity: alert.severity,
          message: alert.message,
          timestamp: alert.timestamp,
          acknowledged: true,
        );
      }
      return alert;
    }).toList();
    state = state.copyWith(alerts: updatedAlerts);
  }

  Future<List<HardwareComponent>> loadHardwareComponents(String cowId) async {
    // TODO: Call actual API
    // Mock data
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      HardwareComponent(
        id: 'hw-001',
        type: 'thermometer',
        status: 'connected',
        lastReading: '38.5°C',
      ),
      HardwareComponent(
        id: 'hw-002',
        type: 'heart_rate_monitor',
        status: 'disconnected',
        lastReading: '72 bpm',
      ),
    ];
  }

  Future<void> pairHardwareComponent(String cowId, HardwareComponent component) async {
    // TODO: Call actual API and integrate with BLE
    await Future.delayed(const Duration(milliseconds: 500));
    final updatedCows = state.cows.map((cow) {
      if (cow.id == cowId) {
        return Cow(
          id: cow.id,
          tag: cow.tag,
          name: cow.name,
          breed: cow.breed,
          ageMonths: cow.ageMonths,
          status: cow.status,
          lastSeen: cow.lastSeen,
          lastVitals: cow.lastVitals,
          location: cow.location,
          hardwareComponents: [...cow.hardwareComponents, component],
        );
      }
      return cow;
    }).toList();
    state = state.copyWith(cows: updatedCows);
  }

  Future<void> unpairHardwareComponent(String cowId, String hardwareId) async {
    // TODO: Call actual API
    await Future.delayed(const Duration(milliseconds: 500));
    final updatedCows = state.cows.map((cow) {
      if (cow.id == cowId) {
        return Cow(
          id: cow.id,
          tag: cow.tag,
          name: cow.name,
          breed: cow.breed,
          ageMonths: cow.ageMonths,
          status: cow.status,
          lastSeen: cow.lastSeen,
          lastVitals: cow.lastVitals,
          location: cow.location,
          hardwareComponents: cow.hardwareComponents.where((hw) => hw.id != hardwareId).toList(),
        );
      }
      return cow;
    }).toList();
    state = state.copyWith(cows: updatedCows);
  }

  void addCow(Cow cow) {
    state = state.copyWith(cows: [...state.cows, cow]);
  }
}

final cowProvider = StateNotifierProvider<CowNotifier, CowState>((ref) {
  return CowNotifier();
});
