import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/abastecimento/data/models/ocpp_transaction.dart';
import 'package:gestop/app/features/abastecimento/presentation/controllers/abastecimento_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uikit/uikit.dart';

class AbastecimentoListPage extends StatefulWidget {
  const AbastecimentoListPage({super.key});

  @override
  State<AbastecimentoListPage> createState() => _AbastecimentoListPageState();
}

class _AbastecimentoListPageState extends State<AbastecimentoListPage> {
  final controller = Injector.get<AbastecimentoController>();

  @override
  void initState() {
    super.initState();
    controller.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadTransactions();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/abastecimento/novo'),
        icon: const Icon(Icons.add),
        label: Text(TextConstant.newSupply),
      ),
      body: RefreshIndicator(
        onRefresh: controller.loadTransactions,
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
                          onTap: () => context.go('/home'),
                          icon: IconConstant.arrowLeft,
                        ),
                        const SizedBox(width: SizeToken.sm),
                        TextHeadlineH2(text: TextConstant.supply),
                      ],
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: Text(
                      controller.idTag.isEmpty
                          ? TextConstant.supplyListHint
                          : '${TextConstant.supplyListHint} (seu idTag: ${controller.idTag})',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: SizeToken.sm),
                  ContentDefault(
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          context.push('/abastecimento/estacoes'),
                      icon: const Icon(Icons.ev_station_outlined),
                      label: Text(TextConstant.supplyNearbyStations),
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),
                ],
              ),
            ),
            if (controller.isLoading)
              const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (controller.errorMessage != null &&
                controller.transactions.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(SizeToken.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          controller.errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: SizeToken.md),
                        ElevatedButton(
                          onPressed: controller.loadTransactions,
                          child: Text(TextConstant.tryAgain),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else if (controller.transactions.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(SizeToken.lg),
                    child: Text(
                      TextConstant.supplyEmpty,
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
                  100,
                ),
                sliver: SliverList.separated(
                  itemCount: controller.transactions.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: SizeToken.sm),
                  itemBuilder: (context, index) {
                    final item = controller.transactions[index];
                    return _TransactionTile(
                      transaction: item,
                      startLabel: _formatDate(item.startTimestamp),
                      isMine: controller.idTag.isNotEmpty &&
                          item.idTag == controller.idTag,
                      onTap: () => context.push(
                        '/abastecimento/${item.transactionId}',
                      ),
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

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({
    required this.transaction,
    required this.startLabel,
    required this.isMine,
    required this.onTap,
  });

  final OcppTransaction transaction;
  final String startLabel;
  final bool isMine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = transaction.isActive;
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(SizeToken.md),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: active
                    ? Colors.green.shade100
                    : Colors.grey.shade200,
                child: Icon(
                  Icons.ev_station,
                  color: active ? Colors.green.shade700 : Colors.grey.shade600,
                ),
              ),
              const SizedBox(width: SizeToken.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.chargePointId,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Conector ${transaction.connectorId} · $startLabel',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isMine
                          ? 'idTag: ${transaction.idTag} · seu'
                          : 'idTag: ${transaction.idTag}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isMine
                                ? Colors.blue.shade700
                                : Colors.grey.shade600,
                          ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: active
                      ? Colors.green.shade50
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  active
                      ? TextConstant.supplyActive
                      : TextConstant.supplyFinished,
                  style: TextStyle(
                    fontSize: 12,
                    color: active
                        ? Colors.green.shade800
                        : Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
