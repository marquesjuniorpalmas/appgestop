import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/contrato/contrato_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/contrato_detail_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/page_item/page_item_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/label_status_contract_situation_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/leading_status_contract_situation_widget.dart';
import 'package:uikit/uikit.dart';

class ListAllContractsWidgets extends StatelessWidget {
  ListAllContractsWidgets({super.key});
  final contratoController = Injector.get<ContratoController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        if (contratoController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (contratoController.isServerError) {
          return Center(
            child: BannerDefault(
              image: ImageConstant.serverError,
              text: TextConstant.serverError,
            ),
          );
        }

        final contracts = contratoController.contratos;

        if (contracts == null || contracts.isEmpty) {
          return Center(
            child: BannerDefault(
              image: ImageConstant.empty,
              text: TextConstant.emptyContracts,
            ),
          );
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: List.generate(contracts.length, (index) {
                  final item = contracts[index];

                  return Column(
                    children: [
                      const DividerDefault(height: 0),
                      InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ContratoDetailWidget(param: item),
                          ),
                        ),
                        child: ContentDefault(
                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: SizeToken.xs,
                            ),
                            title: TextLabelL4Dark(text: item.template.nome),
                            subtitle: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: SizeToken.xxs,
                                  ),
                                  child: Wrap(
                                    spacing: SizeToken.xxs,
                                    runSpacing: SizeToken.xxs,
                                    children: [
                                      LabelStatusContractSituationWidget(
                                        statusId: item.situacao.id.toString(),
                                        status: item.situacao.nome,
                                      ),
                                      LabelTextSecundary(
                                        text: TextConstant.dateSignatureValue(
                                          item.dataAssinatura.toString(),
                                        ),
                                      ),
                                      LabelTextNeutral(
                                        text: TextConstant.dateStartValue(
                                          item.vigenciaInicio.toString(),
                                        ),
                                      ),
                                      if (item.vigenciaFinal != null)
                                        LabelTextInfo(
                                          text: TextConstant.dateEndValue(
                                            item.vigenciaFinal.toString(),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            leading: LeadingStatusContractSituationWidget(
                              statusId: item.situacao.id.toString(),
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
                totalPages: contratoController.totalPages,
                currentPage: contratoController.currentPage,
                onPressed: contratoController.changePage,
              ),
            ],
          ),
        );
      },
    );
  }
}
