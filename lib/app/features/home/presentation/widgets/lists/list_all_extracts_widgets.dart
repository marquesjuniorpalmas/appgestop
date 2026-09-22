import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/acerto/extrato/extrato_acerto_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/extrato_detail_widget.dart';
import 'package:uikit/uikit.dart';

class ListAllExtractsWidgets extends StatelessWidget {
  ListAllExtractsWidgets({super.key});
  final extractController = Injector.get<ExtratoAcertoController>();

  @override
Widget build(BuildContext context) {
  return Observer(
    builder: (context) {
      if (extractController.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      if (extractController.isServerError) {
        return Center(
          child: BannerDefault(
            image: ImageConstant.serverError,
            text: TextConstant.serverError,
          ),
        );
      }

      final extracts = extractController.extratos;

      if (extracts == null || extracts.isEmpty) {
        return Center(
          child: BannerDefault(
            image: ImageConstant.empty,
            text: TextConstant.emptyExtracts,
          ),
        );
      }

      return Column(
        children: List.generate(extracts.length, (index) {
          final item = extracts[index];
          return Column(
            children: [
              const DividerDefault(height: 0,),
              InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExtratoDetailWidget(param: item),
                  ),
                ),
                child: ContentDefault(
                  child: ListTile(
                      contentPadding: EdgeInsets.symmetric(vertical: SizeToken.xs),
                    title: TextLabelL4Dark(
                      text: "ID: #${item.id}",
                    ),
                    subtitle: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextLabelL6Dark(text: TextConstant.codeSettlementValue(item.codigo),),
                        Padding(
                          padding: const EdgeInsets.only(top: SizeToken.xxs),
                          child: Row(
                            spacing: SizeToken.xxs,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              LabelTextPrimary(
                                text: TextConstant.dateValue(item.dataacerto),
                              ),
                              LabelTextSuccess(text: item.situacao),
                            ],
                          ),
                        ),
                      ],
                    ),
                    leading: IconButtonLargeSecundary(
                      onTap: () {},
                      icon: IconConstant.receiptLong,
                    ),
                    trailing: IconMediumDark(
                      icon: IconConstant.arrowForwardIos,
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      );
    },
  );
}
}
