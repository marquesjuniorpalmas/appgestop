import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';

class ChargeEtaEstimator {
  /// Estimativa simples até ~80% de SoC, assumindo bateria típica de 60 kWh.
  static Duration? estimateRemaining(
    OcppTransaction transaction, {
    double targetSoc = 80,
    double assumedBatteryKwh = 60,
  }) {
    if (transaction.meterValues.isEmpty) return null;

    final latest = transaction.meterValues.last;
    final soc = latest.socPercent;
    final powerKw = latest.powerKw;

    if (soc == null) return null;
    if (soc >= targetSoc) return Duration.zero;
    if (powerKw == null || powerKw < 0.5) return null;

    final remainingKwh = (targetSoc - soc) / 100.0 * assumedBatteryKwh;
    final hours = remainingKwh / powerKw;
    final minutes = (hours * 60).ceil().clamp(1, 24 * 60);
    return Duration(minutes: minutes);
  }

  static String formatRemaining(Duration? remaining) {
    if (remaining == null) return 'Tempo restante indisponível';
    if (remaining.inMinutes <= 0) return 'Carga quase no fim (~80%)';
    if (remaining.inMinutes < 60) {
      return '≈ ${remaining.inMinutes} min restantes';
    }
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes.remainder(60);
    if (minutes == 0) return '≈ ${hours}h restantes';
    return '≈ ${hours}h ${minutes}min restantes';
  }

  static String formatElapsed(String? startTimestamp) {
    final start = DateTime.tryParse(startTimestamp ?? '');
    if (start == null) return '';
    final elapsed = DateTime.now().toUtc().difference(start.toUtc());
    if (elapsed.isNegative) return '';
    if (elapsed.inMinutes < 60) return 'Em andamento há ${elapsed.inMinutes} min';
    final hours = elapsed.inHours;
    final minutes = elapsed.inMinutes.remainder(60);
    return 'Em andamento há ${hours}h ${minutes}min';
  }
}
