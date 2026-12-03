import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/abastecimento/presentation/controllers/abastecimento_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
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

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) return '-';
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return value;
    return DateFormat('dd/MM/yyyy HH:mm').format(parsed.toLocal());
  }

  String _formatEnergy(num? meterStart, num? meterStop) {
    if (meterStart == null) return '-';
    if (meterStop == null) return '${meterStart.toStringAsFixed(0)} Wh';
    final used = meterStop - meterStart;
    if (used >= 1000) {
      return '${(used / 1000).toStringAsFixed(2)} kWh';
    }
    return '${used.toStringAsFixed(0)} Wh';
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
                      _InfoCard(
                        children: [
                          _InfoRow(
                            label: TextConstant.supplyStation,
                            value: tx.chargePointId,
                          ),
                          _InfoRow(
                            label: TextConstant.supplyConnector,
                            value: '#${tx.connectorId}',
                          ),
                          _InfoRow(
                            label: TextConstant.supplyStatus,
                            value: tx.isActive
                                ? TextConstant.supplyActive
                                : TextConstant.supplyFinished,
                          ),
                          _InfoRow(
                            label: TextConstant.supplyIdTag,
                            value: tx.idTag,
                          ),
                          _InfoRow(
                            label: TextConstant.supplyStartedAt,
                            value: _formatDate(tx.startTimestamp),
                          ),
                          _InfoRow(
                            label: TextConstant.supplyStoppedAt,
                            value: _formatDate(tx.stopTimestamp),
                          ),
                          _InfoRow(
                            label: TextConstant.supplyEnergy,
                            value: _formatEnergy(tx.meterStart, tx.meterStop),
                          ),
                          if (tx.reason != null && tx.reason!.isNotEmpty)
                            _InfoRow(
                              label: TextConstant.supplyReason,
                              value: tx.reason!,
                            ),
                        ],
                      ),
                      const SizedBox(height: SizeToken.lg),
                      Text(
                        TextConstant.supplyCommands,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: SizeToken.sm),
                      if (controller.isSubmitting)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: SizeToken.md),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else ...[
                        if (tx.isActive)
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
                          onPressed: () => controller.unlockAvailability(tx),
                          icon: const Icon(Icons.lock_open),
                          label: Text(TextConstant.supplyUnlockAvailability),
                        ),
                        const SizedBox(height: SizeToken.sm),
                        OutlinedButton.icon(
                          onPressed: () => controller.unlockConnector(tx),
                          icon: const Icon(Icons.key_outlined),
                          label: Text(TextConstant.supplyUnlockConnector),
                        ),
                      ],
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
