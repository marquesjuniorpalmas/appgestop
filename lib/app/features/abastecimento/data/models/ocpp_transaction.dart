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

  bool get isActive => stopTimestamp == null || stopTimestamp!.isEmpty;

  factory OcppTransaction.fromJson(Map<String, dynamic> json) {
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
    );
  }

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
