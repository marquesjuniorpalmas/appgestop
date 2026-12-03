import 'package:gestop/app/features/abastecimento/data/models/ocpp_meter_value.dart';

class OcppTransaction {
  const OcppTransaction({
    required this.transactionId,
    required this.chargePointId,
    required this.connectorId,
    required this.idTag,
    this.stopIdTag,
    this.meterStart,
    this.meterStop,
    this.reason,
    this.startTimestamp,
    this.stopTimestamp,
    this.createdAt,
    this.updatedAt,
    this.meterValues = const [],
  });

  final int transactionId;
  final String chargePointId;
  final int connectorId;
  final String idTag;
  final String? stopIdTag;
  final num? meterStart;
  final num? meterStop;
  final String? reason;
  final String? startTimestamp;
  final String? stopTimestamp;
  final String? createdAt;
  final String? updatedAt;
  final List<OcppMeterValue> meterValues;

  bool get isActive => stopTimestamp == null || stopTimestamp!.isEmpty;

  double? get deliveredEnergyKwh {
    if (meterStart == null || meterStop == null) return null;
    return (meterStop! - meterStart!) / 1000.0;
  }

  factory OcppTransaction.fromJson(Map<String, dynamic> json) {
    final rawMeters = json['meterValues'];
    final meters = <OcppMeterValue>[];
    if (rawMeters is List) {
      for (final item in rawMeters) {
        if (item is Map) {
          meters.add(OcppMeterValue.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }

    return OcppTransaction(
      transactionId: _asInt(json['transactionId']),
      chargePointId: json['chargePointId']?.toString() ?? '',
      connectorId: _asInt(json['connectorId']),
      idTag: json['idTag']?.toString() ?? '',
      stopIdTag: json['stopIdTag']?.toString(),
      meterStart: json['meterStart'] as num?,
      meterStop: json['meterStop'] as num?,
      reason: json['reason']?.toString(),
      startTimestamp: json['startTimestamp']?.toString(),
      stopTimestamp: json['stopTimestamp']?.toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
      meterValues: meters,
    );
  }

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
