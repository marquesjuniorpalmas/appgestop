import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/enums/document_status_enum.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/card_item_menu_status_document_widget.dart';
import 'package:uikit/uikit.dart';

class CardGroupPersonalDocumentsWidget extends StatelessWidget {
  const CardGroupPersonalDocumentsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentDefault(
      child: Column(
        spacing: SizeToken.xs,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: SizeToken.sm,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: TextButtonIconLargeInfo(
                  text: TextConstant.personalDocuments,
                  icon: IconConstant.person,
                ),
              ),
              LabelTextPrimary(text: TextConstant.countDocuments(6)),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SizeToken.sm),
              border: Border.all(
                color: ColorToken.dark.withValues(alpha: 0.25),
                width: 0.3,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CardItemMenuStatusDocumentWidget(
                  borderRadiusOnTap: BorderRadius.only(
                    topLeft: Radius.circular(SizeToken.sm),
                    topRight: Radius.circular(SizeToken.sm),
                  ),
                  documentStatusEnum: DocumentStatusEnum.VALIDADO,
                  title: TextConstant.citizenCard,
                  subtitle: '10/10/2025',
                  leadingIcon: IconConstant.idCard,
                  onTap: () {},
                ),
                DividerDefault(thickness: 0.3, height: 0),
                CardItemMenuStatusDocumentWidget(
                  documentStatusEnum: DocumentStatusEnum.EM_ANALISE,
                  title: TextConstant.driverLicense,
                  subtitle: '10/10/2025',
                  leadingIcon: IconConstant.idCard,
                  onTap: () {},
                ),
                DividerDefault(thickness: 0.3, height: 0),
                CardItemMenuStatusDocumentWidget(
                  documentStatusEnum: DocumentStatusEnum.PENDENTE,
                  title: TextConstant.tvdeCertificate,
                  subtitle: '10/10/2025',
                  leadingIcon: IconConstant.idCard,
                  onTap: () {},
                ),
                DividerDefault(thickness: 0.3, height: 0),
                CardItemMenuStatusDocumentWidget(
                  documentStatusEnum: DocumentStatusEnum.VALIDADO,
                  title: TextConstant.criminalRecord,
                  subtitle: '10/10/2025',
                  leadingIcon: IconConstant.idCard,
                  onTap: () {},
                ),
                DividerDefault(thickness: 0.3, height: 0),
                CardItemMenuStatusDocumentWidget(
                  documentStatusEnum: DocumentStatusEnum.VALIDADO,
                  title: TextConstant.proofAddress,
                  subtitle: '10/10/2025',
                  leadingIcon: IconConstant.idCard,
                  onTap: () {},
                ),
                DividerDefault(thickness: 0.3, height: 0),
                CardItemMenuStatusDocumentWidget(
                  borderRadiusOnTap: BorderRadius.only(
                    bottomLeft: Radius.circular(SizeToken.sm),
                    bottomRight: Radius.circular(SizeToken.sm),
                  ),
                  documentStatusEnum: DocumentStatusEnum.EM_ANALISE,
                  title: TextConstant.greenReceipt,
                  subtitle: '10/10/2025',
                  leadingIcon: IconConstant.idCard,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
