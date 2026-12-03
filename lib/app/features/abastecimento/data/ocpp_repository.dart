import 'package:dio/dio.dart';
import 'package:gestop/app/core/services/ocpp/ocpp_client.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_station.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';

class OcppRepository {
  OcppRepository({required this.client});

  final OcppClient client;

  Future<List<OcppTransaction>> listTransactions({
    String? idTag,
    int page = 1,
    int limit = 50,
  }) async {
    final response = await client.get(
      '/api/transactions',
      queryParameters: {
        if (idTag != null && idTag.isNotEmpty) 'idTag': idTag,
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

  Future<OcppTransaction> getTransaction(int id) async {
    final response = await client.get('/api/transactions/$id');
    final data = response.data;
    final map = _extractObject(data);
    return OcppTransaction.fromJson(map);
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
    await client.post(
      '/api/stations/$chargePointId/remote-start',
      data: {
        'idTag': idTag,
        'connectorId': connectorId,
        'latitude': latitude,
        'longitude': longitude,
      },
    );
  }

  Future<void> remoteStop({
    required String chargePointId,
    required int transactionId,
    int? connectorId,
  }) async {
    await client.post(
      '/api/stations/$chargePointId/remote-stop',
      data: {
        'transactionId': transactionId,
        if (connectorId != null) 'connectorId': connectorId,
      },
    );
  }

  Future<void> changeAvailability({
    required String chargePointId,
    required int connectorId,
    required String type,
  }) async {
    await client.post(
      '/api/stations/$chargePointId/change-availability',
      data: {
        'connectorId': connectorId,
        'type': type,
      },
    );
  }

  Future<void> unlockConnector({
    required String chargePointId,
    required int connectorId,
  }) async {
    await client.post(
      '/api/stations/$chargePointId/unlock',
      data: {
        'connectorId': connectorId,
      },
    );
  }

  String mapError(Object error) {
    if (error is DioException) {
      final status = error.response?.statusCode;
      final body = error.response?.data;
      String? message;

      if (body is Map) {
        message = body['message']?.toString() ??
            body['error']?.toString() ??
            body['detail']?.toString();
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
