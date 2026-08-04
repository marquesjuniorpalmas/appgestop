import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_tile_quick_shortcut_card_widget.dart';
import 'package:uikit/uikit.dart';

class ListQuickCardWidget extends StatelessWidget {
  ListQuickCardWidget({super.key});
  final List<Widget> _shortcuts = [
    QuickShortcutsCardInfo(
      label: 'Meus Dados',
      icon: IconConstant.user,
      onTap: () {},
    ),
    QuickShortcutsCardSuccess(
      label: 'Carta Verde',
      icon: IconConstant.user,
      onTap: () {},
    ),
    QuickShortcutsCardInfo(
      label: 'Contratos',
      icon: IconConstant.user,
      onTap: () {},
    ),
    QuickShortcutsCardPrimary(
      label: 'Declaração Amigável',
      icon: IconConstant.user,
      onTap: () {},
    ),
    QuickShortcutsCardSecundary(label: 'Extratos', icon: IconConstant.user),
    QuickShortcutsCardSuccess(
      label: 'Envio de Recibos Verdes e Faturas',
      icon: IconConstant.user,
      onTap: () {},
    ),
    QuickShortcutsCardPrimary(label: 'Financeiro', icon: IconConstant.user),
    QuickShortcutsCardSecundary(
      label: 'Participação Acidentes',
      icon: IconConstant.user,
      onTap: () {},
    ),
    QuickShortcutsCardPrimary(
      label: 'Status meus Documentos',
      icon: IconConstant.user,
      onTap: () {},
    ),
    QuickShortcutsCardSuccess(
      label: 'Envio comprovativo transferência bancária',
      icon: IconConstant.user,
      onTap: () {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: SizeToken.lg,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const double minCardWidth = 90.0;
          const double spacing = SizeToken.xs;

          final double availableWidth = constraints.maxWidth;
          int crossAxisCount = (availableWidth / (minCardWidth + spacing))
              .floor();
          if (crossAxisCount < 1) crossAxisCount = 1;

          List<List<Widget>> rows = [];
          for (var i = 0; i < _shortcuts.length; i += crossAxisCount) {
            rows.add(
              _shortcuts.sublist(
                i,
                i + crossAxisCount > _shortcuts.length
                    ? _shortcuts.length
                    : i + crossAxisCount,
              ),
            );
          }

          return Column(
            spacing: SizeToken.xs,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButtonIconLargeInfo(
                text: TextConstant.quickShortcut,
                icon: IconConstant.bolt,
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
                padding: const EdgeInsets.only(top: SizeToken.xs),
                child: ListTileQuickShortcutCardWidget(),
              ),
            ],
          );
        },
      ),
    );
  }
}
