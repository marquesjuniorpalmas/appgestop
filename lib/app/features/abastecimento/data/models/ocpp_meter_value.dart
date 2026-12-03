class OcppSampledValue {
  const OcppSampledValue({
    required this.value,
    this.context,
    this.measurand,
    this.location,
    this.unit,
  });

  final String value;
  final String? context;
  final String? measurand;
  final String? location;
  final String? unit;

  factory OcppSampledValue.fromJson(Map<String, dynamic> json) {
    return OcppSampledValue(
      value: json['value']?.toString() ?? '',
      context: json['context']?.toString(),
      measurand: json['measurand']?.toString(),
      location: json['location']?.toString(),
      unit: json['unit']?.toString(),
    );
  }

  double? get asDouble => double.tryParse(value.replaceAll(',', '.'));
}

class OcppMeterValue {
  const OcppMeterValue({
    required this.timestamp,
    required this.sampledValue,
  });

  final String timestamp;
  final List<OcppSampledValue> sampledValue;

  factory OcppMeterValue.fromJson(Map<String, dynamic> json) {
    final raw = json['sampledValue'];
    final samples = <OcppSampledValue>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          samples.add(
            OcppSampledValue.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return OcppMeterValue(
      timestamp: json['timestamp']?.toString() ?? '',
      sampledValue: samples,
    );
  }

  String get context {
    for (final s in sampledValue) {
      if (s.context != null && s.context!.isNotEmpty) return s.context!;
    }
    return 'Sample';
  }

  double? valueOf(String measurand) {
    for (final s in sampledValue) {
      if (s.measurand == measurand) return s.asDouble;
    }
    return null;
  }

  /// Energia do registrador em kWh.
  double? get energyKwh {
    final register = valueOf('Energy.Active.Import.Register');
    if (register == null) return null;
    return register / 1000.0;
  }

  /// Energia do intervalo em kWh.
  double? get intervalEnergyKwh {
    final interval = valueOf('Energy.Active.Import.Interval');
    if (interval == null) return null;
    return interval / 1000.0;
  }

  double? get powerKw {
    final watts = valueOf('Power.Active.Import');
    if (watts == null) return null;
    return watts / 1000.0;
  }

  double? get currentA => valueOf('Current.Import');

  double? get voltageV => valueOf('Voltage');

  double? get socPercent => valueOf('SoC');

  double? get temperatureC => valueOf('Temperature');
}
