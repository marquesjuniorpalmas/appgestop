import 'package:gestop/app/features/abastecimento/data/models/ocpp_station.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';

class NearbyConnectorInfo {
  const NearbyConnectorInfo({
    required this.connector,
    this.activeTransaction,
    this.estimatedRemaining,
  });

  final OcppConnector connector;
  final OcppTransaction? activeTransaction;
  final Duration? estimatedRemaining;

  bool get isOccupied {
    final status = connector.status.toLowerCase();
    return status == 'charging' ||
        status == 'suspendedevse' ||
        status == 'suspendedev' ||
        status == 'finishing' ||
        status == 'occupied' ||
        activeTransaction != null;
  }

  bool get isAvailable {
    final status = connector.status.toLowerCase();
    return status == 'available' || status == 'preparing';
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
