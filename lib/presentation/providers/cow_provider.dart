import 'package:cowcare/domain/models/cow.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CowState {
  final List<Cow> cows;
  final bool isLoading;
  final String? error;

  CowState({
    this.cows = const [],
    this.isLoading = false,
    this.error,
  });

  CowState copyWith({
    List<Cow>? cows,
    bool? isLoading,
    String? error,
  }) {
    return CowState(
      cows: cows ?? this.cows,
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
        ),
        // Add more cows
      ];
      state = state.copyWith(cows: cows, isLoading: false);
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
}

final cowProvider = StateNotifierProvider<CowNotifier, CowState>((ref) {
  return CowNotifier();
});
