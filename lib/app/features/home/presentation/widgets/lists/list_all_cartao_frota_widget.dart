import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/cartao_frota/cartao_frota_controller.dart';
import 'package:uikit/uikit.dart';

class ListAllCartaoFrotaWidget extends StatelessWidget {
  ListAllCartaoFrotaWidget({super.key});

  final cartaoFrotaController = Injector.get<CartaoFrotaController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (cartaoFrotaController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (cartaoFrotaController.isServerError) {
          return BannerDefault(
            image: ImageConstant.serverError,
            text: TextConstant.serverError,
          );
        }

        final fleetCards = cartaoFrotaController.fleetCards;

        if (fleetCards == null || fleetCards.isEmpty) {
          return BannerDefault(
            image: ImageConstant.empty,
            text: TextConstant.emptyCard,
          );
        }
        return ContentDefault(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SizeToken.sm),
              border: Border.all(
                color: ColorToken.dark.withValues(alpha: 0.25),
                width: 0.3,
              ),
            ),
            child: Column(
              children: List.generate(fleetCards.length, (index) {
                final item = fleetCards[index];

                return Column(
                  children: [
                    if (index > 0)
                      const DividerDefault(height: 0, thickness: 0.3),
                    ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: SizeToken.xs,
                        horizontal: SizeToken.md,
                      ),
                      title: TextLabelL4Dark(
                        text: TextConstant.getCardName(item.cartao.toString()),
                      ),
                      subtitle: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextBodyB2Dark(
                            text: TextConstant.getManagerName(
                              item.administradora.toString(),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [],
                          ),
                          TextBodyB2Dark(
                            text:
                                "${TextConstant.getPin(item.pin.toString())} | ${TextConstant.getFleet(item.frota.toString())}",
                          ),

                          TextBodyB2Dark(
                            text:
                                "${TextConstant.getSituation(item.situacao.toString())} | ${TextConstant.getValidity(item.validade.toString())}",
                          ),
                        ],
                      ),
                      leading: IconLargeDark(
                        onTap: () {},
                        isNarrow: true,
                        padding: SizeToken.xxs,
                        icon: IconConstant.directionsCar,
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
        );
      },
    );
  }
}
