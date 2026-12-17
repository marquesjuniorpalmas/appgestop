import 'package:gestop/app/features/abastecimento/data/models/ocpp_station.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';

class NearbyConnectorInfo {
  const NearbyConnectorInfo({
    required this.connector,
    required this.stationOnline,
    this.activeTransaction,
    this.estimatedRemaining,
  });

  final OcppConnector connector;
  final bool stationOnline;
  final OcppTransaction? activeTransaction;
  final Duration? estimatedRemaining;

  /// Só considera ocupado com carga ativa real, ou Charging/Suspended
  /// enquanto a estação está online. `Finishing` sem transação ativa não ocupa.
  bool get isOccupied {
    if (activeTransaction != null && activeTransaction!.isActive) {
      return true;
    }
    if (!stationOnline) return false;

    final status = connector.status.toLowerCase();
    return status == 'charging' ||
        status == 'suspendedevse' ||
        status == 'suspendedev' ||
        status == 'occupied';
  }

  bool get isAvailable {
    if (isOccupied) return false;
    if (!stationOnline) return false;
    final status = connector.status.toLowerCase();
    return status == 'available' ||
        status == 'preparing' ||
        status == 'finishing';
  }

  String get occupancyLabel {
    if (activeTransaction != null && activeTransaction!.isActive) {
      return 'Ocupado (carregando)';
    }
    if (!stationOnline) {
      return 'Estação offline';
    }
    switch (connector.status.toLowerCase()) {
      case 'available':
        return 'Livre';
      case 'preparing':
        return 'Preparando';
      case 'charging':
        return 'Ocupado (carregando)';
      case 'suspendedevse':
      case 'suspendedev':
        return 'Ocupado (suspenso)';
      case 'finishing':
        return 'Livre (finalizando cabo)';
      case 'faulted':
        return 'Com falha';
      case 'unavailable':
        return 'Indisponível';
      default:
        return connector.status;
    }
  }
}

class NearbyStationInfo {
  const NearbyStationInfo({
    required this.station,
    required this.connectors,
  });

  final OcppStation station;
  final List<NearbyConnectorInfo> connectors;

  double? get distanceMeters => station.distanceMeters;

  bool get hasOccupiedConnector => connectors.any((c) => c.isOccupied);

  bool get hasAvailableConnector => connectors.any((c) => c.isAvailable);
}
