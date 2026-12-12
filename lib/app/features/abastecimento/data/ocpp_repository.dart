import 'package:dio/dio.dart';
import 'package:gestop/app/core/services/ocpp/ocpp_client.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_event.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_station.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';
import 'package:gestop/app/features/abastecimento/data/ocpp_api_exception.dart';

class OcppRepository {
  OcppRepository({required this.client});

  final OcppClient client;

  Future<List<OcppTransaction>> listTransactions({
    String? idTag,
    bool? active,
    int page = 1,
    int limit = 50,
  }) async {
    final response = await client.get(
      '/api/transactions',
      queryParameters: {
        if (idTag != null && idTag.isNotEmpty) 'idTag': idTag,
        if (active != null) 'active': active,
        'page': page,
        'limit': limit,
      },
    );

    final data = response.data;
    final list = _extractList(data);
    return list
        .whereType<Map>()
        .map((e) => OcppTransaction.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<List<OcppTransaction>> listActiveTransactions({
    int page = 1,
    int limit = 50,
  }) {
    return listTransactions(active: true, page: page, limit: limit);
  }

  Future<OcppTransaction> getTransaction(int id) async {
    final response = await client.get('/api/transactions/$id');
    final data = response.data;
    final map = _extractObject(data);
    return OcppTransaction.fromJson(map);
  }

  /// Busca eventos da estação na janela da transação (API não filtra por data).
  Future<List<OcppEvent>> listEventsForTransaction(
    OcppTransaction transaction, {
    int maxPages = 8,
  }) async {
    final start = DateTime.tryParse(transaction.startTimestamp ?? '');
    final stop = DateTime.tryParse(transaction.stopTimestamp ?? '') ??
        DateTime.now().toUtc();
    if (start == null) return const [];

    final windowStart = start.toUtc().subtract(const Duration(minutes: 5));
    final windowEnd = stop.toUtc().add(const Duration(minutes: 5));
    final relevantActions = {
      'RemoteStartTransaction',
      'RemoteStopTransaction',
      'StartTransaction',
      'StopTransaction',
      'Authorize',
      'StatusNotification',
      'MeterValues',
      'AppSessionStarted',
      'UnlockConnector',
      'ChangeAvailability',
    };

    final collected = <OcppEvent>[];
    for (var page = 1; page <= maxPages; page++) {
      final response = await client.get(
        '/api/events',
        queryParameters: {
          'chargePointId': transaction.chargePointId,
          'page': page,
          'limit': 50,
        },
      );
      final list = _extractList(response.data);
      if (list.isEmpty) break;

      var reachedOlder = false;
      for (final raw in list.whereType<Map>()) {
        final event = OcppEvent.fromJson(Map<String, dynamic>.from(raw));
        final created = DateTime.tryParse(event.createdAt)?.toUtc();
        if (created == null) continue;
        if (created.isAfter(windowEnd)) continue;
        if (created.isBefore(windowStart)) {
          reachedOlder = true;
          continue;
        }
        if (!relevantActions.contains(event.action)) continue;

        final eventTx = event.transactionId;
        final eventConnector = event.connectorId;
        final matchesTx =
            eventTx == null || eventTx == transaction.transactionId;
        final matchesConnector = eventConnector == null ||
            eventConnector == 0 ||
            eventConnector == transaction.connectorId;
        if (matchesTx && matchesConnector) {
          collected.add(event);
        }
      }

      final oldest = list
          .whereType<Map>()
          .map((e) => DateTime.tryParse(e['createdAt']?.toString() ?? ''))
          .whereType<DateTime>()
          .map((e) => e.toUtc())
          .fold<DateTime?>(null, (prev, e) {
        if (prev == null || e.isBefore(prev)) return e;
        return prev;
      });
      if (reachedOlder &&
          oldest != null &&
          oldest.isBefore(windowStart)) {
        break;
      }
    }

    collected.sort((a, b) {
      final aTs = DateTime.tryParse(a.createdAt) ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bTs = DateTime.tryParse(b.createdAt) ?? DateTime.fromMillisecondsSinceEpoch(0);
      return aTs.compareTo(bTs);
    });
    return collected;
  }

  Future<List<OcppStation>> listStations({
    int page = 1,
    int limit = 50,
  }) async {
    final response = await client.get(
      '/api/stations',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    final list = _extractList(response.data);
    return list
        .whereType<Map>()
        .map((e) => OcppStation.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Estações dentro do raio (`distanceMeters <= radiusMeters`), mais perto primeiro.
  Future<List<OcppStation>> listNearbyStations({
    required double latitude,
    required double longitude,
  }) async {
    final response = await client.post(
      '/api/stations/nearby',
      data: {
        'latitude': latitude,
        'longitude': longitude,
      },
    );

    final list = _extractList(response.data);
    return list
        .whereType<Map>()
        .map((e) => OcppStation.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<OcppStation> getStation(String chargePointId) async {
    final response = await client.get('/api/stations/$chargePointId');
    return OcppStation.fromJson(_extractObject(response.data));
  }

  Future<void> remoteStart({
    required String chargePointId,
    required String idTag,
    required int connectorId,
    required double latitude,
    required double longitude,
  }) async {
    final response = await client.post(
      '/api/stations/$chargePointId/remote-start',
      data: {
        'idTag': idTag,
        'connectorId': connectorId,
        'latitude': latitude,
        'longitude': longitude,
      },
    );

    _ensureCommandAccepted(response.data, fallback: 'Falha ao iniciar carga.');
  }

  Future<void> remoteStop({
    required String chargePointId,
    required int transactionId,
    int? connectorId,
  }) async {
    final response = await client.post(
      '/api/stations/$chargePointId/remote-stop',
      data: {
        'transactionId': transactionId,
        if (connectorId != null) 'connectorId': connectorId,
      },
    );
    _ensureCommandAccepted(response.data, fallback: 'Falha ao parar carga.');
  }

  Future<void> changeAvailability({
    required String chargePointId,
    required int connectorId,
    required String type,
  }) async {
    final response = await client.post(
      '/api/stations/$chargePointId/change-availability',
      data: {
        'connectorId': connectorId,
        'type': type,
      },
    );
    _ensureCommandAccepted(
      response.data,
      fallback: 'Falha ao alterar disponibilidade do conector.',
    );
  }

  Future<void> unlockConnector({
    required String chargePointId,
    required int connectorId,
  }) async {
    final response = await client.post(
      '/api/stations/$chargePointId/unlock',
      data: {
        'connectorId': connectorId,
      },
    );
    _ensureCommandAccepted(
      response.data,
      fallback: 'Falha ao destrancar o conector.',
    );
  }

  void _ensureCommandAccepted(dynamic body, {required String fallback}) {
    if (body is! Map) return;

    final data = body['data'];
    final status = data is Map
        ? data['status']?.toString()
        : body['status']?.toString();
    final code = body['code']?.toString();
    final note = body['note']?.toString();
    final message = body['message']?.toString();

    if (status == null) {
      // Resposta sem status explícito: não força falha.
      return;
    }

    final normalized = status.toLowerCase();
    final accepted = normalized == 'accepted' || normalized == 'ok';
    if (accepted) return;

    throw OcppApiException(
      code: code,
      message: (note != null && note.isNotEmpty)
          ? note
          : (message != null && message.isNotEmpty)
              ? message
              : '$fallback Status: $status${code != null ? ' ($code)' : ''}.',
    );
  }

  String mapError(Object error) {
    if (error is OcppApiException) {
      return error.message;
    }
    if (error is DioException) {
      final status = error.response?.statusCode;
      final body = error.response?.data;
      String? message;

      if (body is Map) {
        message = body['note']?.toString() ??
            body['message']?.toString() ??
            body['error']?.toString() ??
            body['detail']?.toString();

        final data = body['data'];
        if ((message == null || message.isEmpty) && data is Map) {
          final dataStatus = data['status']?.toString();
          if (dataStatus != null &&
              dataStatus.toLowerCase() != 'accepted' &&
              dataStatus.toLowerCase() != 'ok') {
            message = 'Comando rejeitado pela estação ($dataStatus).';
          }
        }
      } else if (body is String && body.isNotEmpty) {
        message = body;
      }

      if (status == 403) {
        return message ??
            'Você está fora do raio permitido da estação.';
      }
      if (status == 404) {
        return message ?? 'Estação offline ou recurso não encontrado.';
      }
      if (message != null && message.isNotEmpty) {
        return message;
      }
      return 'Falha na comunicação com a estação (${status ?? 'sem resposta'}).';
    }
    return 'Erro inesperado. Tente novamente.';
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map && data['data'] is List) {
      return data['data'] as List<dynamic>;
    }
    return const [];
  }

  Map<String, dynamic> _extractObject(dynamic data) {
    if (data is Map && data['data'] is Map) {
      return Map<String, dynamic>.from(data['data'] as Map);
    }
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    throw StateError('Resposta inválida da API OCPP');
  }
}
