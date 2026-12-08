import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_station.dart';
import 'package:gestop/app/features/abastecimento/presentation/controllers/abastecimento_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class NovoAbastecimentoPage extends StatefulWidget {
  const NovoAbastecimentoPage({super.key});

  @override
  State<NovoAbastecimentoPage> createState() => _NovoAbastecimentoPageState();
}

class _NovoAbastecimentoPageState extends State<NovoAbastecimentoPage> {
  final controller = Injector.get<AbastecimentoController>();

  @override
  void initState() {
    super.initState();
    controller.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.prepareNovoAbastecimento();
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

  Future<void> _start() async {
    final ok = await controller.startCharge();
    if (!mounted) return;
    if (ok) {
      context.go('/abastecimento');
      await controller.loadTransactions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedStation = controller.selectedStation;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      TextHeadlineH2(text: TextConstant.newSupply),
                    ],
                  ),
                ),
                const SizedBox(height: SizeToken.lg),
                ContentDefault(
                  child: _StepCard(
                    step: '1',
                    title: TextConstant.supplyLocationStep,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Icon(
                              controller.locationReady
                                  ? Icons.check_circle
                                  : Icons.location_searching,
                              color: controller.locationReady
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                            const SizedBox(width: SizeToken.sm),
                            Expanded(
                              child: Text(
                                controller.locationStatus ??
                                    TextConstant.supplyLocationWaiting,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: SizeToken.sm),
                        OutlinedButton.icon(
                          onPressed: controller.refreshLocationAndNearby,
                          icon: const Icon(Icons.my_location),
                          label: Text(TextConstant.supplyUpdateLocation),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: SizeToken.md),
                ContentDefault(
                  child: _StepCard(
                    step: '2',
                    title: TextConstant.supplyStationStep,
                    child: controller.isLoading && controller.stations.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.all(SizeToken.md),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        : controller.stations.isEmpty
                            ? Text(
                                controller.errorMessage ??
                                    TextConstant.supplyNoNearbyStations,
                              )
                            : Column(
                                children: controller.stations.map((station) {
                                  final selected =
                                      selectedStation?.chargePointId ==
                                          station.chargePointId;
                                  final distance =
                                      controller.distanceToStation(station);
                                  return _StationTile(
                                    station: station,
                                    selected: selected,
                                    distanceMeters: distance,
                                    withinRadius: true,
                                    onTap: () {
                                      controller.selectStation(station);
                                    },
                                  );
                                }).toList(),
                              ),
                  ),
                ),
                if (selectedStation != null) ...[
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: _StepCard(
                      step: '3',
                      title: TextConstant.supplyConnectorStep,
                      child: Column(
                        children: selectedStation.chargeConnectors.isEmpty
                            ? [
                                Text(TextConstant.supplyNoConnectors),
                              ]
                            : selectedStation.chargeConnectors.map((connector) {
                                final selected =
                                    controller.selectedConnector?.connectorId ==
                                        connector.connectorId;
                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(
                                    selected
                                        ? Icons.radio_button_checked
                                        : Icons.radio_button_off,
                                    color: selected
                                        ? Theme.of(context).colorScheme.primary
                                        : null,
                                  ),
                                  title: Text(
                                    'Conector ${connector.connectorId}',
                                  ),
                                  subtitle: Text(connector.status),
                                  onTap: () =>
                                      controller.selectConnector(connector),
                                );
                              }).toList(),
                      ),
                    ),
                  ),
                ],
                if (controller.selectedConnector != null) ...[
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: _CableWarningCard(),
                  ),
                ],
                const SizedBox(height: SizeToken.lg),
                ContentDefault(
                  child: FilledButton.icon(
                    onPressed: controller.isSubmitting ||
                            !controller.locationReady ||
                            controller.selectedStation == null ||
                            controller.selectedConnector == null
                        ? null
                        : _start,
                    icon: controller.isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.bolt),
                    label: Text(TextConstant.supplyStartCharge),
                  ),
                ),
                const SizedBox(height: SizeToken.xl3),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CableWarningCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SizeToken.md),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF0C36A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.ev_station, color: Colors.orange.shade800),
              const SizedBox(width: SizeToken.sm),
              Expanded(
                child: Text(
                  TextConstant.supplyConnectCableTitle,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.orange.shade900,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: SizeToken.sm),
          Text(
            TextConstant.supplyConnectCableHint,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  height: 1.35,
                  color: Colors.brown.shade900,
                ),
          ),
          const SizedBox(height: SizeToken.sm),
          Text(
            TextConstant.supplyConnectCableStep1,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Text(
            TextConstant.supplyConnectCableStep2,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Text(
            TextConstant.supplyConnectCableStep3,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.step,
    required this.title,
    required this.child,
  });

  final String step;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SizeToken.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 14,
                child: Text(step, style: const TextStyle(fontSize: 12)),
              ),
              const SizedBox(width: SizeToken.sm),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: SizeToken.sm),
          child,
        ],
      ),
    );
  }
}

class _StationTile extends StatelessWidget {
  const _StationTile({
    required this.station,
    required this.selected,
    required this.distanceMeters,
    required this.withinRadius,
    required this.onTap,
  });

  final OcppStation station;
  final bool selected;
  final double? distanceMeters;
  final bool withinRadius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    String subtitle = station.online
        ? TextConstant.supplyOnline
        : TextConstant.supplyOffline;
    if (station.model != null && station.model!.isNotEmpty) {
      subtitle = '$subtitle · ${station.model}';
    }
    if (distanceMeters != null) {
      subtitle = '$subtitle · ${distanceMeters!.toStringAsFixed(0)} m';
    }
    if (station.radiusMeters != null) {
      subtitle = '$subtitle · raio ${station.radiusMeters} m';
    }
    if (!withinRadius) {
      subtitle = '$subtitle · ${TextConstant.supplyOutOfRadius}';
    }

    return ListTile(
      contentPadding: EdgeInsets.zero,
      selected: selected,
      leading: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: selected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(station.name),
      subtitle: Text(subtitle),
      trailing: Icon(
        Icons.circle,
        size: 12,
        color: station.online ? Colors.green : Colors.grey,
      ),
      onTap: station.online ? onTap : null,
    );
  }
}
