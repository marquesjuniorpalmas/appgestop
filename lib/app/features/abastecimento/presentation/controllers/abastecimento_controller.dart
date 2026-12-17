import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gestop/app/features/abastecimento/data/models/nearby_station_info.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_event.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_station.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_timeline_item.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';
import 'package:gestop/app/features/abastecimento/data/ocpp_repository.dart';
import 'package:gestop/app/features/abastecimento/presentation/utils/abastecimento_message_helper.dart';
import 'package:gestop/app/features/abastecimento/presentation/utils/charge_eta_estimator.dart';
import 'package:gestop/app/features/abastecimento/presentation/utils/ocpp_detail_formatters.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/user/user_viewmodel.dart';

class AbastecimentoController extends ChangeNotifier {
  AbastecimentoController({
    required this.repository,
    required this.userViewmodel,
  });

  final OcppRepository repository;
  final UserViewmodel userViewmodel;

  bool isLoading = false;
  bool isSubmitting = false;
  String? errorMessage;

  List<OcppTransaction> transactions = [];
  OcppTransaction? selectedTransaction;
  List<OcppEvent> transactionEvents = [];
  List<OcppTimelineItem> timelineItems = [];
  List<OcppStation> stations = [];
  List<NearbyStationInfo> nearbyStationsOverview = [];
  bool isLoadingNearbyOverview = false;
  String? nearbyOverviewError;

  Position? currentPosition;
  String? locationStatus;
  bool locationReady = false;

  OcppStation? selectedStation;
  OcppConnector? selectedConnector;

  String get idTag {
    final id = userViewmodel.user?.id;
    if (id == null) return '';
    return id.toString();
  }

  Future<void> loadTransactions() async {
    if (idTag.isEmpty) {
      errorMessage = 'Usuário não identificado. Faça login novamente.';
      transactions = [];
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Só transações do usuário logado (exclui LOCAL_UNKNOWN e outros idTags).
      transactions = await repository.listTransactions(idTag: idTag);
    } catch (e) {
      errorMessage = repository.mapError(e);
      AbastecimentoMessageHelper.showError(errorMessage ?? 'Erro inesperado.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadTransactionDetail(int id) async {
    isLoading = true;
    errorMessage = null;
    transactionEvents = [];
    timelineItems = [];
    notifyListeners();

    try {
      final tx = await repository.getTransaction(id);
      selectedTransaction = tx;
      try {
        transactionEvents = await repository.listEventsForTransaction(tx);
      } catch (_) {
        transactionEvents = [];
      }
      timelineItems = buildTransactionTimeline(
        transaction: tx,
        events: transactionEvents,
      );
    } catch (e) {
      errorMessage = repository.mapError(e);
      AbastecimentoMessageHelper.showError(errorMessage ?? 'Erro inesperado.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadNearbyStationsOverview({int maxStations = 5}) async {
    isLoadingNearbyOverview = true;
    nearbyOverviewError = null;
    notifyListeners();

    try {
      final ok = await ensureLocation();
      if (!ok || currentPosition == null) {
        nearbyStationsOverview = [];
        nearbyOverviewError =
            locationStatus ?? 'Ative a localização para ver as estações próximas.';
        return;
      }

      final position = currentPosition!;
      final stationsList = await repository.listStations(limit: 100);
      final withDistance = stationsList.map((station) {
        final distance = (station.latitude != null && station.longitude != null)
            ? _haversineMeters(
                position.latitude,
                position.longitude,
                station.latitude!,
                station.longitude!,
              )
            : null;
        return station.copyWith(distanceMeters: distance);
      }).toList();

      withDistance.sort((a, b) {
        final da = a.distanceMeters;
        final db = b.distanceMeters;
        if (da == null && db == null) return a.name.compareTo(b.name);
        if (da == null) return 1;
        if (db == null) return -1;
        return da.compareTo(db);
      });

      final nearest = withDistance.take(maxStations).toList();
      final activeTxs = await repository.listActiveTransactions(limit: 100);

      final enriched = <NearbyStationInfo>[];
      for (final station in nearest) {
        OcppStation detailed = station;
        try {
          final detail = await repository.getStation(station.chargePointId);
          detailed = station.copyWith(
            connectors: detail.connectors.isNotEmpty
                ? detail.connectors
                : station.connectors,
            online: detail.online,
            model: detail.model ?? station.model,
            name: detail.name.isNotEmpty ? detail.name : station.name,
          );
        } catch (_) {
          // Mantém dados da listagem se o detalhe falhar.
        }

        final connectors = detailed.chargeConnectors.map((connector) {
          OcppTransaction? active;
          for (final tx in activeTxs) {
            if (tx.chargePointId == detailed.chargePointId &&
                tx.connectorId == connector.connectorId &&
                tx.isActive) {
              active = tx;
              break;
            }
          }
          return NearbyConnectorInfo(
            connector: connector,
            stationOnline: detailed.online,
            activeTransaction: active,
            estimatedRemaining: active == null
                ? null
                : ChargeEtaEstimator.estimateRemaining(active),
          );
        }).toList();

        enriched.add(
          NearbyStationInfo(station: detailed, connectors: connectors),
        );
      }

      nearbyStationsOverview = enriched;
    } catch (e) {
      nearbyStationsOverview = [];
      nearbyOverviewError = repository.mapError(e);
      AbastecimentoMessageHelper.showError(nearbyOverviewError!);
    } finally {
      isLoadingNearbyOverview = false;
      notifyListeners();
    }
  }

  Future<void> prepareNovoAbastecimento() async {
    selectedStation = null;
    selectedConnector = null;
    stations = [];
    errorMessage = null;
    notifyListeners();

    final ok = await ensureLocation();
    if (ok) {
      await loadNearbyStations();
    }
  }

  Future<bool> refreshLocationAndNearby() async {
    final ok = await ensureLocation();
    if (!ok) return false;
    await loadNearbyStations();
    return true;
  }

  Future<bool> ensureLocation() async {
    locationReady = false;
    locationStatus = 'Obtendo localização...';
    notifyListeners();

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        locationStatus =
            'Ative o GPS do aparelho para iniciar o abastecimento.';
        notifyListeners();
        return false;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        locationStatus = 'Permissão de localização negada.';
        notifyListeners();
        return false;
      }

      if (permission == LocationPermission.deniedForever) {
        locationStatus =
            'Permissão de localização bloqueada. Libere nas configurações do aparelho.';
        notifyListeners();
        return false;
      }

      currentPosition = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      locationReady = true;
      locationStatus =
          'Localização OK (${currentPosition!.latitude.toStringAsFixed(5)}, ${currentPosition!.longitude.toStringAsFixed(5)})';
      notifyListeners();
      return true;
    } catch (_) {
      locationStatus = 'Não foi possível obter a localização.';
      notifyListeners();
      return false;
    }
  }

  Future<void> loadNearbyStations() async {
    final position = currentPosition;
    if (position == null) {
      stations = [];
      errorMessage = 'Localização necessária para encontrar estações próximas.';
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    selectedStation = null;
    selectedConnector = null;
    notifyListeners();

    try {
      final list = await repository.listNearbyStations(
        latitude: position.latitude,
        longitude: position.longitude,
      );
      stations = list;
      if (list.length == 1 && list.first.online) {
        await selectStation(list.first);
      } else if (list.isEmpty) {
        errorMessage =
            'Nenhuma estação no raio da sua localização. Aproxime-se do carregador.';
      }
    } catch (e) {
      errorMessage = repository.mapError(e);
      AbastecimentoMessageHelper.showError(errorMessage ?? 'Erro inesperado.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectStation(OcppStation station) async {
    selectedStation = station;
    selectedConnector = null;
    notifyListeners();

    // `/nearby` costuma vir com connectors: {} — busca o detalhe da estação.
    try {
      final detail = await repository.getStation(station.chargePointId);
      final merged = station.copyWith(
        connectors: detail.connectors.isNotEmpty
            ? detail.connectors
            : station.connectors,
        online: detail.online,
        model: detail.model ?? station.model,
        name: detail.name.isNotEmpty ? detail.name : station.name,
      );
      final index = stations.indexWhere(
        (s) => s.chargePointId == station.chargePointId,
      );
      if (index >= 0) {
        stations = [...stations]..[index] = merged;
      }
      selectedStation = merged;
      final available = merged.chargeConnectors;
      if (available.length == 1) {
        selectedConnector = available.first;
      }
    } catch (e) {
      AbastecimentoMessageHelper.showError(repository.mapError(e));
    }
    notifyListeners();
  }

  void selectConnector(OcppConnector connector) {
    selectedConnector = connector;
    notifyListeners();
  }

  double? distanceToStation(OcppStation station) {
    if (station.distanceMeters != null) {
      return station.distanceMeters;
    }
    final position = currentPosition;
    if (position == null ||
        station.latitude == null ||
        station.longitude == null) {
      return null;
    }
    return _haversineMeters(
      position.latitude,
      position.longitude,
      station.latitude!,
      station.longitude!,
    );
  }

  bool isWithinRadius(OcppStation station) {
    // `/nearby` já devolve só estações dentro do raio.
    if (station.distanceMeters != null) return true;
    if (!station.hasGeofence) return true;
    final distance = distanceToStation(station);
    if (distance == null) return false;
    return distance <= station.radiusMeters!;
  }

  Future<bool> startCharge() async {
    if (idTag.isEmpty) {
      AbastecimentoMessageHelper.showError('Usuário não identificado.');
      return false;
    }
    if (!locationReady || currentPosition == null) {
      final ok = await ensureLocation();
      if (!ok) {
        AbastecimentoMessageHelper.showError(
          locationStatus ?? 'Localização necessária.',
        );
        return false;
      }
    }
    final station = selectedStation;
    final connector = selectedConnector;
    if (station == null || connector == null) {
      AbastecimentoMessageHelper.showError(
        'Selecione a estação e o conector.',
      );
      return false;
    }
    if (!station.online) {
      AbastecimentoMessageHelper.showError('A estação está offline.');
      return false;
    }
    if (station.hasGeofence && !isWithinRadius(station)) {
      AbastecimentoMessageHelper.showError(
        'Você está fora do raio permitido da estação.',
      );
      return false;
    }

    isSubmitting = true;
    notifyListeners();

    try {
      await repository.remoteStart(
        chargePointId: station.chargePointId,
        idTag: idTag,
        connectorId: connector.connectorId,
        latitude: currentPosition!.latitude,
        longitude: currentPosition!.longitude,
      );
      AbastecimentoMessageHelper.showSuccess(
        'Abastecimento',
        'Comando de início de carga enviado.',
      );
      return true;
    } catch (e) {
      AbastecimentoMessageHelper.showError(repository.mapError(e));
      return false;
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> stopCharge(OcppTransaction transaction) async {
    isSubmitting = true;
    notifyListeners();
    try {
      await repository.remoteStop(
        chargePointId: transaction.chargePointId,
        transactionId: transaction.transactionId,
        connectorId: transaction.connectorId,
      );
      AbastecimentoMessageHelper.showSuccess(
        'Abastecimento',
        'Comando de parada enviado.',
      );
      await loadTransactionDetail(transaction.transactionId);
    } catch (e) {
      AbastecimentoMessageHelper.showError(repository.mapError(e));
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> lockConnector(OcppTransaction transaction) async {
    await _changeAvailability(transaction, 'Inoperative', 'Conector bloqueado.');
  }

  Future<void> unlockAvailability(OcppTransaction transaction) async {
    await _changeAvailability(transaction, 'Operative', 'Conector liberado.');
  }

  Future<void> unlockConnector(OcppTransaction transaction) async {
    isSubmitting = true;
    notifyListeners();
    try {
      await repository.unlockConnector(
        chargePointId: transaction.chargePointId,
        connectorId: transaction.connectorId,
      );
      AbastecimentoMessageHelper.showSuccess(
        'Abastecimento',
        'Comando de destrancar enviado.',
      );
    } catch (e) {
      AbastecimentoMessageHelper.showError(repository.mapError(e));
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> _changeAvailability(
    OcppTransaction transaction,
    String type,
    String successMessage,
  ) async {
    isSubmitting = true;
    notifyListeners();
    try {
      await repository.changeAvailability(
        chargePointId: transaction.chargePointId,
        connectorId: transaction.connectorId,
        type: type,
      );
      AbastecimentoMessageHelper.showSuccess('Abastecimento', successMessage);
    } catch (e) {
      AbastecimentoMessageHelper.showError(repository.mapError(e));
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  double _haversineMeters(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371000.0;
    final dLat = _toRad(lat2 - lat1);
    final dLon = _toRad(lon2 - lon1);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRad(lat1)) *
            math.cos(_toRad(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadius * c;
  }

  double _toRad(double degrees) => degrees * math.pi / 180;
}
