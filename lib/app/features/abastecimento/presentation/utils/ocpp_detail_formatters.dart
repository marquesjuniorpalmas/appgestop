import 'package:gestop/app/features/abastecimento/data/models/ocpp_event.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_meter_value.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_timeline_item.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';
import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

final _dateTimeFormat = DateFormat('dd/MM/yyyy HH:mm:ss');
final _dateTimeShortFormat = DateFormat('dd/MM/yyyy HH:mm');
final _numberPt = NumberFormat('#,##0.000', 'pt_BR');
final _numberPt2 = NumberFormat('#,##0.00', 'pt_BR');

tz.Location get _portugalLocation => tz.getLocation('Europe/Lisbon');

/// Converte qualquer instante para horário de Portugal (Europe/Lisbon).
tz.TZDateTime toPortugalTime(DateTime value) {
  return tz.TZDateTime.from(value.toUtc(), _portugalLocation);
}

/// Converte timestamps OCPP para o fuso do Gestop (Europe/Lisbon).
tz.TZDateTime? parseOcppDateTime(String? value) {
  if (value == null || value.isEmpty) return null;
  final parsed = DateTime.tryParse(value);
  if (parsed == null) return null;
  return toPortugalTime(parsed);
}

String formatOcppDateTime(String? value, {bool short = false}) {
  final local = parseOcppDateTime(value);
  if (local == null) {
    return (value == null || value.isEmpty) ? '-' : value;
  }
  return (short ? _dateTimeShortFormat : _dateTimeFormat).format(local);
}

String formatPortugalDateTime(DateTime value, {bool short = false}) {
  final local = toPortugalTime(value);
  return (short ? _dateTimeShortFormat : _dateTimeFormat).format(local);
}

String formatKwh(num? value, {int decimals = 3}) {
  if (value == null) return '-';
  if (decimals <= 2) return _numberPt2.format(value);
  return _numberPt.format(value);
}

String formatMeterWhAsKwh(num? wh) {
  if (wh == null) return '-';
  return '${formatKwh(wh / 1000.0)} kWh';
}

String meterContextLabel(String context) {
  switch (context) {
    case 'Transaction.Begin':
      return 'Início da carga';
    case 'Transaction.End':
      return 'Fim da carga';
    case 'Sample.Periodic':
      return 'Amostra periódica';
    case 'Sample.Clock':
      return 'Amostra';
    default:
      return context;
  }
}

String stopReasonLabel(String? reason) {
  switch (reason) {
    case 'Local':
      return 'Local (usuário/estação)';
    case 'Remote':
      return 'Remoto';
    case 'EmergencyStop':
      return 'Parada de emergência';
    case 'EVDisconnected':
      return 'Veículo desconectado';
    case 'PowerLoss':
      return 'Falta de energia';
    case 'Other':
      return 'Outro';
    default:
      return reason == null || reason.isEmpty ? '—' : reason;
  }
}

List<OcppTimelineItem> buildTransactionTimeline({
  required OcppTransaction transaction,
  required List<OcppEvent> events,
}) {
  final items = <OcppTimelineItem>[];

  for (final event in events) {
    // Medições completas vêm de transaction.meterValues (evita duplicar).
    if (event.action == 'MeterValues') continue;
    final ts = DateTime.tryParse(event.createdAt);
    if (ts == null) continue;
    items.add(_timelineFromEvent(event, ts));
  }

  for (final meter in transaction.meterValues) {
    final ts = DateTime.tryParse(meter.timestamp);
    if (ts == null) continue;
    items.add(
      OcppTimelineItem(
        title: meterContextLabel(meter.context),
        subtitle: 'Medições do conector',
        timestamp: toPortugalTime(ts),
        details: _meterDetails(meter),
      ),
    );
  }

  // Garante blocos de início/fim mesmo sem eventos ricos.
  final startTs = DateTime.tryParse(transaction.startTimestamp ?? '');
  if (startTs != null &&
      !items.any((i) => i.title == 'Início da carga' && i.subtitle.startsWith('Tag'))) {
    items.add(
      OcppTimelineItem(
        title: 'Início da carga',
        subtitle: 'Tag ${transaction.idTag} · Conector ${transaction.connectorId}',
        timestamp: toPortugalTime(startTs),
        details: [
          if (transaction.meterStart != null)
            'Medidor inicial: ${formatMeterWhAsKwh(transaction.meterStart)}',
        ],
      ),
    );
  }

  final stopTs = DateTime.tryParse(transaction.stopTimestamp ?? '');
  if (stopTs != null && !items.any((i) => i.title == 'Fim da carga')) {
    items.add(
      OcppTimelineItem(
        title: 'Fim da carga',
        subtitle: 'Motivo: ${stopReasonLabel(transaction.reason)}',
        timestamp: toPortugalTime(stopTs),
        details: [
          if (transaction.meterStop != null)
            'Medidor final: ${formatMeterWhAsKwh(transaction.meterStop)}',
          if (transaction.deliveredEnergyKwh != null)
            'Energia entregue: ${formatKwh(transaction.deliveredEnergyKwh, decimals: 2)} kWh',
          'Tag de parada: ${transaction.stopIdTag?.isNotEmpty == true ? transaction.stopIdTag! : '—'}',
        ],
      ),
    );
  }

  items.sort((a, b) => a.timestamp.compareTo(b.timestamp));
  return items;
}

OcppTimelineItem _timelineFromEvent(OcppEvent event, DateTime ts) {
  switch (event.action) {
    case 'RemoteStartTransaction':
      return OcppTimelineItem(
        title: 'Início remoto',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
      );
    case 'RemoteStopTransaction':
      return OcppTimelineItem(
        title: 'Parada remota',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
      );
    case 'Authorize':
      return OcppTimelineItem(
        title: 'Autorização',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
        details: [
          if (event.payload['idTag'] != null)
            'Tag: ${event.payload['idTag']}',
          if (event.payload['accepted'] == true) 'Status: aceita',
          if (event.payload['accepted'] == false) 'Status: rejeitada',
        ],
      );
    case 'StartTransaction':
      return OcppTimelineItem(
        title: 'Início da carga',
        subtitle:
            'Tag ${event.payload['idTag'] ?? '—'} · Conector ${event.payload['connectorId'] ?? '—'}',
        timestamp: toPortugalTime(ts),
        details: [
          if (event.payload['meterStart'] != null)
            'Medidor inicial: ${formatMeterWhAsKwh(event.payload['meterStart'] as num)}',
        ],
      );
    case 'StopTransaction':
      final meterStop = event.payload['meterStop'];
      final reason = event.payload['reason']?.toString();
      return OcppTimelineItem(
        title: 'Fim da carga',
        subtitle: 'Motivo: ${stopReasonLabel(reason)}',
        timestamp: toPortugalTime(ts),
        details: [
          if (meterStop is num)
            'Medidor final: ${formatMeterWhAsKwh(meterStop)}',
        ],
      );
    case 'StatusNotification':
      return OcppTimelineItem(
        title: 'Status do conector',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
        details: [
          if (event.payload['status'] != null)
            'Status: ${event.payload['status']}',
          if (event.payload['errorCode'] != null)
            'Erro: ${event.payload['errorCode']}',
        ],
      );
    case 'AppSessionStarted':
      return OcppTimelineItem(
        title: 'Sessão do app',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
        details: [
          if (event.payload['idTag'] != null)
            'Tag ${event.payload['idTag']} · Conector ${event.payload['connectorId'] ?? '—'}',
        ],
      );
    case 'MeterValues':
      return OcppTimelineItem(
        title: 'Medições do conector',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
      );
    case 'UnlockConnector':
      return OcppTimelineItem(
        title: 'Destrancar conector',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
      );
    case 'ChangeAvailability':
      final type = event.payload['type']?.toString();
      return OcppTimelineItem(
        title: type == 'Inoperative'
            ? 'Bloquear conector'
            : 'Liberar conector',
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
      );
    default:
      return OcppTimelineItem(
        title: event.action,
        subtitle: 'Evento OCPP',
        timestamp: toPortugalTime(ts),
      );
  }
}

List<String> _meterDetails(OcppMeterValue meter) {
  final details = <String>[];
  if (meter.energyKwh != null) {
    details.add('Energia acumulada: ${formatKwh(meter.energyKwh)} kWh');
  }
  final powerW = meter.valueOf('Power.Active.Import');
  if (powerW != null) {
    details.add('Potência: ${powerW.toStringAsFixed(0)} W');
  }
  if (meter.currentA != null) {
    details.add('Corrente: ${meter.currentA!.toStringAsFixed(3)} A');
  }
  if (meter.voltageV != null) {
    details.add('Tensão: ${meter.voltageV} V');
  }
  if (meter.socPercent != null) {
    details.add('Bateria (SoC): ${meter.socPercent!.toStringAsFixed(0)} Percent');
  }
  if (meter.temperatureC != null) {
    details.add('Temperatura: ${meter.temperatureC!.toStringAsFixed(0)} Celsius');
  }
  if (meter.intervalEnergyKwh != null) {
    details.add(
      'Energia no intervalo: ${formatKwh(meter.intervalEnergyKwh)} kWh',
    );
  }
  return details;
}
