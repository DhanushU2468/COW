import 'dart:async';

import 'package:cowcare/domain/models/alert.dart';
import 'package:cowcare/domain/models/cow.dart';
import 'package:cowcare/domain/models/user.dart';

class MockBackend {
  static final MockBackend _instance = MockBackend._internal();

  factory MockBackend() {
    return _instance;
  }

  MockBackend._internal() {
    _init();
  }

  final _cows = <Cow>[];
  final _alerts = <Alert>[];
  final _users = <String, User>{};
  final _tokenUserMap = <String, User>{};

  void _init() {
    // Initialize mock data
    _users['farmer@farm.com'] = User(id: 'u1', role: 'farmer', farmId: 'f1');
    _users['vet@farm.com'] = User(id: 'u2', role: 'vet', farmId: 'f1');
    _users['admin@farm.com'] = User(id: 'u3', role: 'admin', farmId: 'f1');

    _cows.addAll([
      Cow(
        id: 'cow-001',
        tag: 'EID123',
        name: 'Bessie',
        breed: 'Holstein',
        ageMonths: 36,
        status: 'normal',
        lastSeen: DateTime.parse('2025-09-01T10:00:00Z'),
        lastVitals: Vitals(
          temp: 38.6,
          hr: 72,
          activity: 0.45,
          ts: DateTime.parse('2025-09-01T10:00:00Z'),
        ),
        location: Location(lat: 12.3456, lon: 77.1234),
      ),
      // Add more cows as needed
    ]);
  }

  Future<AuthResponse> login(String email, String password) async {
    // Simple mock login: accept any password if email exists
    final user = _users[email];
    if (user == null) {
      throw Exception('Invalid credentials');
    }
    final token = 'mock-token-for-${user.id}';
    _tokenUserMap[token] = user;
    return AuthResponse(token: token, user: user);
  }

  Future<List<Cow>> getCows(String farmId) async {
    // Return cows for the farm
    return _cows.where((cow) => cow.id.startsWith('cow')).toList();
  }

  Future<List<Vitals>> getVitals(String cowId, DateTime from, DateTime to) async {
    // Return mock vitals timeseries for the cow
    final now = DateTime.now().toUtc();
    final vitals = <Vitals>[];
    for (int i = 0; i < 24; i++) {
      final ts = now.subtract(Duration(hours: i));
      vitals.add(Vitals(
        temp: 37.5 + (i % 5) * 0.2,
        hr: 70 + (i % 10),
        activity: 0.3 + (i % 3) * 0.1,
        ts: ts,
      ));
    }
    return vitals.where((v) => v.ts.isAfter(from) && v.ts.isBefore(to)).toList();
  }

  Future<void> acknowledgeAlert(String alertId) async {
    final alert = _alerts.firstWhere((a) => a.alertId == alertId, orElse: () => throw Exception('Alert not found'));
    alert.acknowledged = true;
  }

  Future<void> addCow(Cow cow) async {
    _cows.add(cow);
  }

  // Add more mock API methods as needed
}
