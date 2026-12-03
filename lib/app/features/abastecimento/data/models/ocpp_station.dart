class OcppConnector {
  const OcppConnector({
    required this.connectorId,
    required this.status,
    this.errorCode,
  });

  final int connectorId;
  final String status;
  final String? errorCode;

  bool get isAvailable =>
      status.toLowerCase() == 'available' ||
      status.toLowerCase() == 'preparing';

  factory OcppConnector.fromJson(Map<String, dynamic> json) {
    return OcppConnector(
      connectorId: _asInt(json['connectorId']),
      status: json['status']?.toString() ?? 'Unknown',
      errorCode: json['errorCode']?.toString(),
    );
  }

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}

class OcppStation {
  const OcppStation({
    required this.chargePointId,
    required this.name,
    this.location,
    this.latitude,
    this.longitude,
    this.radiusMeters,
    this.distanceMeters,
    this.online = false,
    this.model,
    this.connectors = const [],
  });

  final String chargePointId;
  final String name;
  final String? location;
  final double? latitude;
  final double? longitude;
  final int? radiusMeters;
  final double? distanceMeters;
  final bool online;
  final String? model;
  final List<OcppConnector> connectors;

  bool get hasGeofence =>
      latitude != null && longitude != null && radiusMeters != null;

  List<OcppConnector> get chargeConnectors =>
      connectors.where((c) => c.connectorId > 0).toList();

  OcppStation copyWith({
    String? chargePointId,
    String? name,
    String? location,
    double? latitude,
    double? longitude,
    int? radiusMeters,
    double? distanceMeters,
    bool? online,
    String? model,
    List<OcppConnector>? connectors,
  }) {
    return OcppStation(
      chargePointId: chargePointId ?? this.chargePointId,
      name: name ?? this.name,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radiusMeters: radiusMeters ?? this.radiusMeters,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      online: online ?? this.online,
      model: model ?? this.model,
      connectors: connectors ?? this.connectors,
    );
  }

  factory OcppStation.fromJson(Map<String, dynamic> json) {
    final connectorsRaw = json['connectors'];
    final List<OcppConnector> connectors = [];

    if (connectorsRaw is Map) {
      for (final entry in connectorsRaw.values) {
        if (entry is Map<String, dynamic>) {
          connectors.add(OcppConnector.fromJson(entry));
        } else if (entry is Map) {
          connectors.add(
            OcppConnector.fromJson(Map<String, dynamic>.from(entry)),
          );
        }
      }
    } else if (connectorsRaw is List) {
      for (final entry in connectorsRaw) {
        if (entry is Map<String, dynamic>) {
          connectors.add(OcppConnector.fromJson(entry));
        } else if (entry is Map) {
          connectors.add(
            OcppConnector.fromJson(Map<String, dynamic>.from(entry)),
          );
        }
      }
    }

    connectors.sort((a, b) => a.connectorId.compareTo(b.connectorId));

    return OcppStation(
      chargePointId: json['chargePointId']?.toString() ?? '',
      name: json['name']?.toString() ??
          json['chargePointId']?.toString() ??
          'Estação',
      location: json['location']?.toString(),
      latitude: _asDouble(json['latitude']),
      longitude: _asDouble(json['longitude']),
      radiusMeters: _asIntNullable(json['radiusMeters']),
      distanceMeters: _asDouble(json['distanceMeters']),
      online: json['online'] == true || json['connected'] == true,
      model: json['model']?.toString(),
      connectors: connectors,
    );
  }

  static double? _asDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  static int? _asIntNullable(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }
}
