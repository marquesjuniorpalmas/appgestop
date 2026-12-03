import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_tile_quick_shortcut_card_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class ListQuickCardWidget extends StatelessWidget {
  const ListQuickCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> shortcuts = [
      QuickShortcutsCardPrimary(
        label: TextConstant.supply,
        icon: IconConstant.bolt,
        onTap: () => context.push('/abastecimento'),
      ),
      QuickShortcutsCardSecundary(
        label: TextConstant.extracts,
        icon: IconConstant.receiptLong,
        onTap: () => context.push('/document/extract'),
      ),
      QuickShortcutsCardInfo(
        label: TextConstant.myData,
        icon: IconConstant.user,
        onTap: () => context.push('/me'),
      ),
      QuickShortcutsCardSuccess(
        label: TextConstant.greenCard,
        icon: IconConstant.docs,
        onTap: () => context.push('/document/green-card'),
      ),
      QuickShortcutsCardSecundary(
        label: TextConstant.accidentReporting,
        icon: IconConstant.e911Emergency,
        onTap: () => context.push('/shortly'),
      ),
      QuickShortcutsCardInfo(
        label: TextConstant.contracts,
        icon: IconConstant.handshake,
        onTap: () => context.push('/document/contract'),
      ),
      QuickShortcutsCardPrimary(
        label: TextConstant.friendlyDeclaration,
        icon: IconConstant.carCrash,
        onTap: () => context.push('/document/friendly-declaration'),
      ),

      QuickShortcutsCardSuccess(
        label: TextConstant.shipmentsReceiptsInvoices,
        icon: IconConstant.uploadFile,
        onTap: () => context.push('/document/register/green-receipts-invoice'),
      ),
      QuickShortcutsCardInfo(
        label: TextConstant.companyData,
        icon: IconConstant.domain,
        onTap: () => context.push('/document/company-fleet'),
      ),

      QuickShortcutsCardPrimary(
        label: TextConstant.statusSendDocuments,
        icon: IconConstant.grading,
        onTap: () => context.push('/document'),
      ),

      QuickShortcutsCardSuccess(
        label: TextConstant.sendingBankTransfer,
        icon: IconConstant.accountBalance,
        onTap: () => context.push('/shortly'),
      ),

      QuickShortcutsCardSecundary(
        label: TextConstant.tvdeSticker,
        icon: IconConstant.ambulance,
        onTap: () => context.push('/document/distico-tvde'),
      ),
      QuickShortcutsCardSuccess(
        label: TextConstant.changeIBAN,
        icon: IconConstant.checkbook,
        onTap: () => context.push('/shortly'),
      ),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SizeToken.lg),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const double minCardWidth = 90.0;
          const double spacing = SizeToken.xs;

          final double availableWidth = constraints.maxWidth;
          int crossAxisCount = (availableWidth / (minCardWidth + spacing))
              .floor();
          if (crossAxisCount < 1) crossAxisCount = 1;

          List<List<Widget>> rows = [];
          for (var i = 0; i < shortcuts.length; i += crossAxisCount) {
            rows.add(
              shortcuts.sublist(
                i,
                i + crossAxisCount > shortcuts.length
                    ? shortcuts.length
                    : i + crossAxisCount,
              ),
            );
          }

          return Column(
            spacing: SizeToken.xs,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: SizeToken.xxs),
                child: TextButtonIconLargeInfo(
                  text: TextConstant.quickShortcut,
                  icon: IconConstant.bolt,
                ),
              ),
              Column(
                children: rows.map((rowItems) {
                  final int missingItems = crossAxisCount - rowItems.length;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: spacing),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ...rowItems.asMap().entries.map((entry) {
                            final index = entry.key;
                            final item = entry.value;
                            final isLastInRow =
                                index == rowItems.length - 1 &&
                                missingItems == 0;
                            final rightPadding = isLastInRow ? 0.0 : spacing;

                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(right: rightPadding),
                                child: item,
                              ),
                            );
                          }),
                          ...List.generate(missingItems, (index) {
                            final isLastEntry = index == missingItems - 1;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: isLastEntry ? 0.0 : spacing,
                                ),
                                child: const SizedBox.shrink(),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: SizeToken.sm,
                  bottom: SizeToken.xs,
                ),
                child: ListTileQuickShortcutCardWidget(),
              ),
            ],
          );
        },
      ),
    );
  }
}
