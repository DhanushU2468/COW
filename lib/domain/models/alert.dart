class Alert {
  final String alertId;
  final String cowId;
  final String severity; // critical, warning, info
  final String message;
  final DateTime timestamp;
  bool acknowledged;

  Alert({
    required this.alertId,
    required this.cowId,
    required this.severity,
    required this.message,
    required this.timestamp,
    this.acknowledged = false,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      alertId: json['alertId'],
      cowId: json['cowId'],
      severity: json['severity'],
      message: json['message'],
      timestamp: DateTime.parse(json['timestamp'] ?? json['ts']),
      acknowledged: json['acknowledged'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'alertId': alertId,
      'cowId': cowId,
      'severity': severity,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
      'acknowledged': acknowledged,
    };
  }
}
