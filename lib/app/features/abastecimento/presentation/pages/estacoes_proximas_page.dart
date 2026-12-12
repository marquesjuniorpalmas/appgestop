import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/abastecimento/data/models/nearby_station_info.dart';
import 'package:gestop/app/features/abastecimento/presentation/controllers/abastecimento_controller.dart';
import 'package:gestop/app/features/abastecimento/presentation/utils/charge_eta_estimator.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class EstacoesProximasPage extends StatefulWidget {
  const EstacoesProximasPage({super.key});

  @override
  State<EstacoesProximasPage> createState() => _EstacoesProximasPageState();
}

class _EstacoesProximasPageState extends State<EstacoesProximasPage> {
  final controller = Injector.get<AbastecimentoController>();

  @override
  void initState() {
    super.initState();
    controller.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadNearbyStationsOverview();
    });
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    controller.removeListener(_onChanged);
    super.dispose();
  }

  String _statusLabel(String status) {
    switch (status.toLowerCase()) {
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
        return 'Finalizando';
      case 'faulted':
        return 'Com falha';
      case 'unavailable':
        return 'Indisponível';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: controller.loadNearbyStationsOverview,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: SizeToken.xl3),
                  ContentDefault(
                    child: Row(
                      children: [
                        IconButtonLargeDark(
                          onTap: () => context.pop(),
                          icon: IconConstant.arrowLeft,
                        ),
                        const SizedBox(width: SizeToken.sm),
                        Expanded(
                          child: TextHeadlineH2(
                            text: TextConstant.supplyNearbyStations,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: Text(
                      TextConstant.supplyNearbyStationsHint,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),
                ],
              ),
            ),
            if (controller.isLoadingNearbyOverview)
              const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (controller.nearbyOverviewError != null &&
                controller.nearbyStationsOverview.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(SizeToken.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          controller.nearbyOverviewError!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: SizeToken.md),
                        ElevatedButton(
                          onPressed: controller.loadNearbyStationsOverview,
                          child: Text(TextConstant.tryAgain),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else if (controller.nearbyStationsOverview.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(SizeToken.lg),
                    child: Text(
                      TextConstant.supplyNearbyStationsEmpty,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  SizeToken.lg,
                  0,
                  SizeToken.lg,
                  SizeToken.xl3,
                ),
                sliver: SliverList.separated(
                  itemCount: controller.nearbyStationsOverview.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: SizeToken.md),
                  itemBuilder: (context, index) {
                    final info = controller.nearbyStationsOverview[index];
                    return _StationOverviewCard(
                      info: info,
                      rank: index + 1,
                      statusLabel: _statusLabel,
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StationOverviewCard extends StatelessWidget {
  const _StationOverviewCard({
    required this.info,
    required this.rank,
    required this.statusLabel,
  });

  final NearbyStationInfo info;
  final int rank;
  final String Function(String status) statusLabel;

  @override
  Widget build(BuildContext context) {
    final station = info.station;
    final distance = station.distanceMeters;

    return Container(
      padding: const EdgeInsets.all(SizeToken.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 14,
                child: Text('$rank', style: const TextStyle(fontSize: 12)),
              ),
              const SizedBox(width: SizeToken.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      station.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        station.online
                            ? TextConstant.supplyOnline
                            : TextConstant.supplyOffline,
                        if (station.model != null && station.model!.isNotEmpty)
                          station.model!,
                        if (distance != null)
                          '${distance.toStringAsFixed(0)} m',
                      ].join(' · '),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.circle,
                size: 12,
                color: station.online ? Colors.green : Colors.grey,
              ),
            ],
          ),
          const SizedBox(height: SizeToken.sm),
          if (info.connectors.isEmpty)
            Text(
              TextConstant.supplyNoConnectors,
              style: Theme.of(context).textTheme.bodyMedium,
            )
          else
            ...info.connectors.map((connectorInfo) {
              final occupied = connectorInfo.isOccupied;
              final tx = connectorInfo.activeTransaction;
              final soc = tx?.meterValues.isNotEmpty == true
                  ? tx!.meterValues.last.socPercent
                  : null;
              final power = tx?.meterValues.isNotEmpty == true
                  ? tx!.meterValues.last.powerKw
                  : null;

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: SizeToken.sm),
                padding: const EdgeInsets.all(SizeToken.sm),
                decoration: BoxDecoration(
                  color: occupied
                      ? Colors.orange.shade50
                      : Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: occupied
                        ? Colors.orange.shade200
                        : Colors.green.shade200,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Conector ${connectorInfo.connector.connectorId} · ${statusLabel(connectorInfo.connector.status)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    if (occupied) ...[
                      const SizedBox(height: 4),
                      Text(
                        ChargeEtaEstimator.formatRemaining(
                          connectorInfo.estimatedRemaining,
                        ),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      if (tx != null) ...[
                        Text(
                          ChargeEtaEstimator.formatElapsed(tx.startTimestamp),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        if (soc != null || power != null)
                          Text(
                            [
                              if (soc != null)
                                'Bateria: ${soc.toStringAsFixed(0)}%',
                              if (power != null)
                                'Potência: ${power.toStringAsFixed(1)} kW',
                            ].join(' · '),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    ] else
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          TextConstant.supplyConnectorFree,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
