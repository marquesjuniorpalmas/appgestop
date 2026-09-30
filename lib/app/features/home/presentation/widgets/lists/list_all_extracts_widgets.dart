import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/acerto/extrato/extrato_acerto_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/extrato_detail_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/page_item/page_item_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/label_status_extract_situation_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/leading_status_extract_situation_widget.dart';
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

        return SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: List.generate(extracts.length, (index) {
                  final item = extracts[index];
                  return Column(
                    children: [
                      const DividerDefault(height: 0),
                      InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ExtratoDetailWidget(param: item),
                          ),
                        ),
                        child: ContentDefault(
                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: SizeToken.xs,
                            ),
                            title: TextLabelL4Dark(text: "ID: #${item.id}"),
                            subtitle: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextLabelL6Dark(
                                  text: TextConstant.codeSettlementValue(item.codigo),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: SizeToken.xxs),
                                  child: Wrap(
                                    spacing: SizeToken.xxs,
                                    runSpacing: SizeToken.xxs,
                                    children: [
                                      LabelTextDark(
                                        text: TextConstant.dateValue(item.dataacerto),
                                      ),
                                      LabelStatusExtractSituationWidget(
                                        statusId: item.situacaoId.toString(),
                                        status: item.situacao,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            leading: LeadingStatusExtractSituationWidget(
                              statusId: item.situacaoId.toString(),
                              onTap: () {},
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
              ),
              PageItemWidget(
                totalPages: extractController.totalPages,
                currentPage: extractController.currentPage,
                onPressed: extractController.changePage,
              ),
            ],
          ),
        );
      },
    );
  }
}
