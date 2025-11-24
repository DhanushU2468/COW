class Cow {
  final String id;
  final String tag;
  final String? name;
  final String breed;
  final int ageMonths;
  final String status; // normal, warning, critical
  final DateTime lastSeen;
  final Vitals? lastVitals;
  final Location? location;
  final List<HardwareComponent> hardwareComponents;

  Cow({
    required this.id,
    required this.tag,
    this.name,
    required this.breed,
    required this.ageMonths,
    required this.status,
    required this.lastSeen,
    this.lastVitals,
    this.location,
    this.hardwareComponents = const [],
  });

  factory Cow.fromJson(Map<String, dynamic> json) {
    return Cow(
      id: json['id'],
      tag: json['tag'],
      name: json['name'],
      breed: json['breed'],
      ageMonths: json['ageMonths'],
      status: json['status'],
      lastSeen: DateTime.parse(json['lastSeen']),
      lastVitals: json['lastVitals'] != null ? Vitals.fromJson(json['lastVitals']) : null,
      location: json['location'] != null ? Location.fromJson(json['location']) : null,
      hardwareComponents: json['hardwareComponents'] != null
          ? (json['hardwareComponents'] as List).map((e) => HardwareComponent.fromJson(e)).toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tag': tag,
      'name': name,
      'breed': breed,
      'ageMonths': ageMonths,
      'status': status,
      'lastSeen': lastSeen.toIso8601String(),
      'lastVitals': lastVitals?.toJson(),
      'location': location?.toJson(),
      'hardwareComponents': hardwareComponents.map((e) => e.toJson()).toList(),
    };
  }
}

class Vitals {
  final double temp;
  final int hr;
  final double activity;
  final DateTime ts;

  Vitals({
    required this.temp,
    required this.hr,
    required this.activity,
    required this.ts,
  });

  factory Vitals.fromJson(Map<String, dynamic> json) {
    return Vitals(
      temp: json['temp'].toDouble(),
      hr: json['hr'],
      activity: json['activity'].toDouble(),
      ts: DateTime.parse(json['ts']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temp': temp,
      'hr': hr,
      'activity': activity,
      'ts': ts.toIso8601String(),
    };
  }
}

class Location {
  final double lat;
  final double lon;

  Location({
    required this.lat,
    required this.lon,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      lat: json['lat'].toDouble(),
      lon: json['lon'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lon': lon,
    };
  }
}

class HardwareComponent {
  final String id;
  final String type; // e.g., 'thermometer', 'heart_rate_monitor'
  final String status; // e.g., 'connected', 'disconnected'
  final String? lastReading; // e.g., '38.5°C', '72 bpm'

  HardwareComponent({
    required this.id,
    required this.type,
    required this.status,
    this.lastReading,
  });

  factory HardwareComponent.fromJson(Map<String, dynamic> json) {
    return HardwareComponent(
      id: json['id'],
      type: json['type'],
      status: json['status'],
      lastReading: json['lastReading'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'status': status,
      'lastReading': lastReading,
    };
  }
}
