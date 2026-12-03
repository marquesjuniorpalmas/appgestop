class OcppEvent {
  const OcppEvent({
    required this.id,
    required this.chargePointId,
    required this.direction,
    required this.action,
    required this.createdAt,
    this.payload = const {},
  });

  final int id;
  final String chargePointId;
  final String direction;
  final String action;
  final String createdAt;
  final Map<String, dynamic> payload;

  factory OcppEvent.fromJson(Map<String, dynamic> json) {
    final rawPayload = json['payload'];
    return OcppEvent(
      id: _asInt(json['id']),
      chargePointId: json['chargePointId']?.toString() ?? '',
      direction: json['direction']?.toString() ?? '',
      action: json['action']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      payload: rawPayload is Map
          ? Map<String, dynamic>.from(rawPayload)
          : const {},
    );
  }

  int? get transactionId {
    final value = payload['transactionId'];
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '');
  }

  int? get connectorId {
    final value = payload['connectorId'];
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '');
  }

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
