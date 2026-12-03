import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_meter_value.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_timeline_item.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';
import 'package:gestop/app/features/abastecimento/presentation/controllers/abastecimento_controller.dart';
import 'package:gestop/app/features/abastecimento/presentation/utils/ocpp_detail_formatters.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class AbastecimentoDetailPage extends StatefulWidget {
  const AbastecimentoDetailPage({super.key, required this.transactionId});

  final int transactionId;

  @override
  State<AbastecimentoDetailPage> createState() =>
      _AbastecimentoDetailPageState();
}

class _AbastecimentoDetailPageState extends State<AbastecimentoDetailPage> {
  final controller = Injector.get<AbastecimentoController>();

  @override
  void initState() {
    super.initState();
    controller.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadTransactionDetail(widget.transactionId);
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

  @override
  Widget build(BuildContext context) {
    final tx = controller.selectedTransaction;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () =>
            controller.loadTransactionDetail(widget.transactionId),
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
                        TextHeadlineH2(text: TextConstant.supplyDetail),
                      ],
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),
                ],
              ),
            ),
            if (controller.isLoading && tx == null)
              const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (tx == null)
              SliverFillRemaining(
                child: Center(
                  child: Text(
                    controller.errorMessage ?? TextConstant.supplyNotFound,
                  ),
                ),
              )
            else
              SliverToBoxAdapter(
                child: ContentDefault(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SummaryCard(transaction: tx),
                      if (tx.isActive) ...[
                        const SizedBox(height: SizeToken.lg),
                        Text(
                          TextConstant.supplyCommands,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: SizeToken.sm),
                        if (controller.isSubmitting)
                          const Padding(
                            padding:
                                EdgeInsets.symmetric(vertical: SizeToken.md),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        else ...[
                          FilledButton.icon(
                            onPressed: () => controller.stopCharge(tx),
                            icon: const Icon(Icons.stop_circle_outlined),
                            label: Text(TextConstant.supplyStopCharge),
                          ),
                          const SizedBox(height: SizeToken.sm),
                          OutlinedButton.icon(
                            onPressed: () => controller.lockConnector(tx),
                            icon: const Icon(Icons.lock_outline),
                            label: Text(TextConstant.supplyLockConnector),
                          ),
                          const SizedBox(height: SizeToken.sm),
                          OutlinedButton.icon(
                            onPressed: () =>
                                controller.unlockAvailability(tx),
                            icon: const Icon(Icons.lock_open),
                            label:
                                Text(TextConstant.supplyUnlockAvailability),
                          ),
                          const SizedBox(height: SizeToken.sm),
                          OutlinedButton.icon(
                            onPressed: () => controller.unlockConnector(tx),
                            icon: const Icon(Icons.key_outlined),
                            label: Text(TextConstant.supplyUnlockConnector),
                          ),
                        ],
                      ],
                      const SizedBox(height: SizeToken.lg),
                      Text(
                        TextConstant.supplyMeasurementsTable,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: SizeToken.sm),
                      _MeasurementsTable(meterValues: tx.meterValues),
                      const SizedBox(height: SizeToken.lg),
                      Text(
                        TextConstant.supplyTimeline,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${controller.timelineItems.length} eventos',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: SizeToken.sm),
                      _TimelineList(items: controller.timelineItems),
                      const SizedBox(height: SizeToken.xl3),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.transaction});

  final OcppTransaction transaction;

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      children: [
        _InfoRow(
          label: TextConstant.supplyStation,
          value: transaction.chargePointId,
        ),
        _InfoRow(
          label: TextConstant.supplyConnector,
          value: '#${transaction.connectorId}',
        ),
        _InfoRow(
          label: TextConstant.supplyStatus,
          value: transaction.isActive
              ? TextConstant.supplyActive
              : TextConstant.supplyFinished,
        ),
        _InfoRow(
          label: TextConstant.supplyIdTag,
          value: transaction.idTag,
        ),
        _InfoRow(
          label: TextConstant.supplyStartedAt,
          value: formatOcppDateTime(transaction.startTimestamp),
        ),
        _InfoRow(
          label: TextConstant.supplyStoppedAt,
          value: formatOcppDateTime(transaction.stopTimestamp),
        ),
        _InfoRow(
          label: TextConstant.supplyEnergy,
          value: transaction.deliveredEnergyKwh != null
              ? '${formatKwh(transaction.deliveredEnergyKwh, decimals: 2)} kWh'
              : formatMeterWhAsKwh(transaction.meterStart),
        ),
        if (transaction.reason != null && transaction.reason!.isNotEmpty)
          _InfoRow(
            label: TextConstant.supplyReason,
            value: stopReasonLabel(transaction.reason),
          ),
      ],
    );
  }
}

class _MeasurementsTable extends StatelessWidget {
  const _MeasurementsTable({required this.meterValues});

  final List<OcppMeterValue> meterValues;

  @override
  Widget build(BuildContext context) {
    if (meterValues.isEmpty) {
      return Text(
        TextConstant.supplyNoMeasurements,
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowHeight: 40,
          dataRowMinHeight: 40,
          dataRowMaxHeight: 56,
          columns: const [
            DataColumn(label: Text('Horário')),
            DataColumn(label: Text('Contexto')),
            DataColumn(label: Text('Energia (kWh)')),
            DataColumn(label: Text('Potência (kW)')),
            DataColumn(label: Text('Corrente (A)')),
            DataColumn(label: Text('Tensão (V)')),
            DataColumn(label: Text('Bateria %')),
            DataColumn(label: Text('Temp. °C')),
          ],
          rows: meterValues.map((meter) {
            return DataRow(
              cells: [
                DataCell(Text(formatOcppDateTime(meter.timestamp))),
                DataCell(Text(meterContextLabel(meter.context))),
                DataCell(Text(
                  meter.intervalEnergyKwh != null
                      ? formatKwh(meter.intervalEnergyKwh)
                      : (meter.energyKwh != null
                          ? formatKwh(meter.energyKwh)
                          : '-'),
                )),
                DataCell(Text(
                  meter.powerKw != null
                      ? formatKwh(meter.powerKw, decimals: 2)
                      : '-',
                )),
                DataCell(Text(
                  meter.currentA != null
                      ? meter.currentA!.toStringAsFixed(3)
                      : '-',
                )),
                DataCell(Text(
                  meter.voltageV != null ? '${meter.voltageV}' : '-',
                )),
                DataCell(Text(
                  meter.socPercent != null
                      ? meter.socPercent!.toStringAsFixed(0)
                      : '-',
                )),
                DataCell(Text(
                  meter.temperatureC != null
                      ? meter.temperatureC!.toStringAsFixed(0)
                      : '-',
                )),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _TimelineList extends StatelessWidget {
  const _TimelineList({required this.items});

  final List<OcppTimelineItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Text(
        TextConstant.supplyNoTimeline,
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }

    return Column(
      children: [
        for (var i = 0; i < items.length; i++)
          _TimelineTile(
            item: items[i],
            isLast: i == items.length - 1,
          ),
      ],
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({
    required this.item,
    required this.isLast,
  });

  final OcppTimelineItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: Colors.grey.shade300,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: SizeToken.sm),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : SizeToken.md),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(SizeToken.md),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatOcppDateTime(item.timestamp.toIso8601String()),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (item.details.isNotEmpty) ...[
                      const SizedBox(height: SizeToken.sm),
                      for (final detail in item.details)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 2),
                          child: Text(
                            detail,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SizeToken.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(children: children),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade700,
                  ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
