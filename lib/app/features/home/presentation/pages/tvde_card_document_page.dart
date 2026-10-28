import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/card_item_individual_widget.dart';
import 'package:uikit/uikit.dart';
import 'package:go_router/go_router.dart';

class TvdeCardDocumentPage extends StatefulWidget {
  const TvdeCardDocumentPage({super.key});

  @override
  State<TvdeCardDocumentPage> createState() => _TvdeCardDocumentPageState();
}

class _TvdeCardDocumentPageState extends State<TvdeCardDocumentPage> {
  final shareService = Injector.get<ShareService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => {},
        child: LayoutBuilder(
          builder: (context, constraints) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: Row(
                      spacing: SizeToken.xs,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              IconButtonLargeDark(
                                onTap: () => context.push('/home'),
                                icon: IconConstant.arrowLeft,
                              ),
                              const SizedBox(width: SizeToken.sm),
                              Expanded(
                                child: TextHeadlineH2(
                                  text: TextConstant.companyData,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButtonLargeDark(
                          onTap: () async {
                            await shareService.shareTextLink(
                              TextConstant.appDownloadsLinks,
                            );
                          },
                          icon: IconConstant.share,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),

                  ContentDefault(
                    child: TextLabelL3Dark(
                      text: TextConstant.companyFleetDocumentsDescription,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(
                      top: SizeToken.md,
                      bottom: SizeToken.xs,
                    ),
                    child: DividerDefault(),
                  ),
                  const SizedBox(height: SizeToken.xs),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: SizeToken.lg,
                        ),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(SizeToken.sm),
                              topRight: Radius.circular(SizeToken.sm),
                            ),
                            border: Border(
                              top: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              left: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              right: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                            ),
                          ),

                          child: ExpansionTile(
                            tilePadding: EdgeInsets.only(right: SizeToken.xs),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(SizeToken.sm),
                                topRight: Radius.circular(SizeToken.sm),
                              ),
                            ),
                            collapsedShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(SizeToken.sm),
                                topRight: Radius.circular(SizeToken.sm),
                              ),
                            ),
                            title: CardItemIndividualWidget(
                              title: TextConstant.generalInformation,
                              subtitle: TextConstant.accessDataCompany,
                              leadingIcon: IconConstant.domain,
                              isTrailing: false,
                            ),
                            children: [
                              const DividerDefault(thickness: 0.2, height: 1),

                              Padding(
                                padding: EdgeInsetsGeometry.only(
                                  bottom: SizeToken.lg,
                                  left: SizeToken.md,
                                  right: SizeToken.md,
                                  top: SizeToken.md,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: SizeToken.md,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.xs,
                                      children: [
                                        TextLabelL4Dark(
                                          text: TextConstant.companyName,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Observer(
                                              builder: (context) {
                                                return InputCopy(
                                                  hintText: TextConstant
                                                      .companyNameCurrent,
                                                  sufixIcon:
                                                      IconConstant.contentCopy,
                                                  sufixOnTap: () async {
                                                    await shareService.copyTextLink(
                                                      TextConstant
                                                          .companyNameCurrent,
                                                      TextConstant.successCopiedTitle(
                                                        TextConstant
                                                            .companyName,
                                                      ),
                                                      TextConstant.successCopiedMessage(
                                                        TextConstant.companyName
                                                            .toLowerCase(),
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: SizeToken.xxs,
                                          ),
                                          child: TextLabelL6SemiDark(
                                            text: TextConstant
                                                .clickFieldCompanyNameAbove,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.xs,
                                      children: [
                                        TextLabelL4Dark(
                                          text: TextConstant.iban,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Observer(
                                              builder: (context) {
                                                return InputCopy(
                                                  hintText:
                                                      TextConstant.ibanCurrent,
                                                  sufixIcon:
                                                      IconConstant.contentCopy,
                                                  sufixOnTap: () async {
                                                    await shareService.copyTextLink(
                                                      TextConstant.ibanCurrent,
                                                      TextConstant.successCopiedTitle(
                                                        TextConstant.iban,
                                                      ),
                                                      TextConstant.successCopiedMessage(
                                                        TextConstant.iban,
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: SizeToken.xxs,
                                          ),
                                          child: TextLabelL6SemiDark(
                                            text: TextConstant
                                                .clickFieldIbanAbove,
                                          ),
                                        ),
                                      ],
                                    ),

                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.xs,
                                      children: [
                                        TextLabelL4Dark(
                                          text: TextConstant.companyTaxpayer,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Observer(
                                              builder: (context) {
                                                return InputCopy(
                                                  hintText: TextConstant
                                                      .companyTaxpayerCurrent,
                                                  sufixIcon:
                                                      IconConstant.contentCopy,
                                                  sufixOnTap: () async {
                                                    await shareService.copyTextLink(
                                                      TextConstant
                                                          .companyTaxpayerCurrent,
                                                      TextConstant.successCopiedTitle(
                                                        TextConstant
                                                            .companyTaxpayer,
                                                      ),
                                                      TextConstant.successCopiedMessage(
                                                        TextConstant
                                                            .companyTaxpayer
                                                            .toLowerCase(),
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: SizeToken.xxs,
                                          ),
                                          child: TextLabelL6SemiDark(
                                            text: TextConstant
                                                .clickFieldCompanyTaxpayerAbove,
                                          ),
                                        ),
                                      ],
                                    ),

                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.xs,
                                      children: [
                                        TextLabelL4Dark(
                                          text: TextConstant.household,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Observer(
                                              builder: (context) {
                                                return InputCopy(
                                                  maxLines: 5,
                                                  hintText:
                                                      TextConstant.addressApp,
                                                  sufixIcon:
                                                      IconConstant.contentCopy,
                                                  sufixOnTap: () async {
                                                    await shareService.copyTextLink(
                                                      TextConstant.addressApp,
                                                      TextConstant.successCopiedTitle(
                                                        TextConstant.household,
                                                        isMale: false,
                                                      ),
                                                      TextConstant.successCopiedMessage(
                                                        TextConstant.household
                                                            .toLowerCase(),
                                                        isMale: false,
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: SizeToken.xxs,
                                          ),
                                          child: TextLabelL6SemiDark(
                                            text: TextConstant
                                                .clickFieldHouseholdAbove,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: SizeToken.lg,
                        ),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              left: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              right: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                            ),
                          ),
                          child: ExpansionTile(
                            shape: Border(),
                            tilePadding: EdgeInsets.only(right: SizeToken.xs),
                            title: CardItemIndividualWidget(
                              title: TextConstant.tvdeCard,
                              subtitle: TextConstant.clickAccessTvdeCard,
                              leadingIcon: IconConstant.docsSolid,
                              isTrailing: false,
                            ),
                            children: [
                              const DividerDefault(thickness: 0.2, height: 1),

                              Padding(
                                padding: EdgeInsetsGeometry.only(
                                  bottom: SizeToken.lg,
                                  left: SizeToken.md,
                                  right: SizeToken.md,
                                  top: SizeToken.md,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          SizeToken.sm,
                                        ),
                                        border: Border.all(
                                          color: ColorToken.dark.withValues(
                                            alpha: 0.25,
                                          ),
                                          width: 0.2,
                                        ),
                                      ),
                                      child: CardItemIndividualWidget(
                                        title: TextConstant.accessTvdeCard,
                                        subtitle:
                                            TextConstant.clickAccessTvdeCard,
                                        leadingIcon: IconConstant.docsSolid,
                                        onTap: () =>
                                            context.push('/document/tvde-card'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: SizeToken.lg,
                        ),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              left: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              right: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                            ),
                          ),
                          child: ExpansionTile(
                            shape: Border(),
                            tilePadding: EdgeInsets.only(right: SizeToken.xs),
                            title: CardItemIndividualWidget(
                              title: TextConstant.slotTableTitle,
                              subtitle: TextConstant.accessAboutCompany(
                                TextConstant.slotTableTitle,
                                isMale: false,
                              ),
                              leadingIcon: IconConstant.euroSymbol,
                              isTrailing: false,
                            ),
                            children: [
                              const DividerDefault(thickness: 0.2, height: 1),

                              Padding(
                                padding: EdgeInsetsGeometry.only(
                                  bottom: SizeToken.lg,
                                  left: SizeToken.md,
                                  right: SizeToken.md,
                                  top: SizeToken.md,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextBodyB1Dark(
                                              text:
                                                  TextConstant.searchSlotValue,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: SizeToken.md),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.md,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .slotTableDescription
                                                  .toUpperCase(),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: SizeToken.xs),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: SizeToken.sm,
                                      ),
                                      child: Table(
                                        columnWidths: const {
                                          0: FlexColumnWidth(3),
                                          1: FlexColumnWidth(2),
                                        },
                                        defaultVerticalAlignment:
                                            TableCellVerticalAlignment.middle,
                                        border: TableBorder.all(
                                          color: ColorToken.dark,
                                          width: 0.5,
                                        ),
                                        children: [
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.semiSuccess,
                                                  padding: const EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextLabelL4Dark(
                                                    text: TextConstant.billing,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                color: ColorToken.semiInfo,
                                                padding: const EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextLabelL4Dark(
                                                  text: 'SLOT',
                                                ),
                                              ),
                                            ],
                                          ),
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.light,
                                                  padding: const EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextBodyB1Dark(
                                                    text:
                                                        TextConstant.noTravel
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                color: ColorToken.light,
                                                padding: const EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: '0,00 €',
                                                ),
                                              ),
                                            ],
                                          ),
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.light,
                                                  padding: const EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextBodyB1Dark(
                                                    text:
                                                        TextConstant.fromToValue(
                                                          '0,01',
                                                          '150,00',
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                color: ColorToken.light,
                                                padding: const EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: '15,00 €',
                                                ),
                                              ),
                                            ],
                                          ),
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.light,
                                                  padding: const EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextBodyB1Dark(
                                                    text:
                                                        TextConstant.fromToValue(
                                                          '150,01',
                                                          '300,00',
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                color: ColorToken.light,
                                                padding: const EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: '25,00 €',
                                                ),
                                              ),
                                            ],
                                          ),
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.light,
                                                  padding: const EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextBodyB1Dark(
                                                    text:
                                                        TextConstant.fromToValue(
                                                          '300,01',
                                                          '400,00',
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                color: ColorToken.light,
                                                padding: const EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: '40,00 €',
                                                ),
                                              ),
                                            ],
                                          ),
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.light,
                                                  padding: const EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextBodyB1Dark(
                                                    text:
                                                        TextConstant.fromToValue(
                                                          '400,01',
                                                          '1.100,00',
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                color: ColorToken.light,
                                                padding: const EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: '50,00 €',
                                                ),
                                              ),
                                            ],
                                          ),
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.light,
                                                  padding: const EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextBodyB1Dark(
                                                    text:
                                                        TextConstant.fromToValue(
                                                          '1.100,01',
                                                          '1.800,00',
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                color: ColorToken.light,
                                                padding: const EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: '80,00 €',
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: SizeToken.sm),
                                      child: TextBodyB1Dark(
                                        text: TextConstant.slotAlternativeOpcion,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: SizeToken.lg,
                        ),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              left: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                              right: BorderSide(
                                color: ColorToken.dark.withValues(alpha: 0.25),
                                width: 0.3,
                              ),
                            ),
                          ),
                          child: ExpansionTile(
                            shape: Border(),
                            tilePadding: EdgeInsets.only(right: SizeToken.xs),
                            title: CardItemIndividualWidget(
                              title: TextConstant.aboutFleetCard,
                              subtitle: TextConstant.accessInformationAbout(
                                TextConstant.fleetCard,
                              ),
                              leadingIcon: IconConstant.badgeSolid,
                              isTrailing: false,
                            ),
                            children: [
                              const DividerDefault(thickness: 0.2, height: 1),

                              Padding(
                                padding: EdgeInsetsGeometry.only(
                                  bottom: SizeToken.lg,
                                  left: SizeToken.md,
                                  right: SizeToken.md,
                                  top: SizeToken.md,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.md,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text: TextConstant
                                                  .fleetCardOperationtTitle,
                                            ),
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .fleetCardOperationtDescription,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text:
                                                  TextConstant.usagePeriodTitle,
                                            ),
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .usagePeriodDescription,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text: TextConstant
                                                  .automaticDiscountTitle,
                                            ),
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .automaticDiscountDescription,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text: TextConstant.benefitsTitle,
                                            ),
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .benefitsDescription,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text: TextConstant
                                                  .controlTransparencyTitle,
                                            ),
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .controlTransparencyDescription,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text: TextConstant
                                                  .cardSecurityTitle,
                                            ),
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .cardSecurityDescription,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text:
                                                  TextConstant.advantagesTitle,
                                            ),
                                            TextBodyB1Dark(
                                              text: TextConstant
                                                  .advantagesDescription,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: SizeToken.lg,
                        ),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(SizeToken.sm),
                              bottomRight: Radius.circular(SizeToken.sm),
                            ),
                            border: Border.all(
                              color: ColorToken.dark.withValues(alpha: 0.25),
                              width: 0.3,
                            ),
                          ),
                          child: ExpansionTile(
                            tilePadding: EdgeInsets.only(right: SizeToken.xs),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(SizeToken.sm),
                                bottomLeft: Radius.circular(SizeToken.sm),
                              ),
                            ),
                            collapsedShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(SizeToken.sm),
                                bottomRight: Radius.circular(SizeToken.sm),
                              ),
                            ),
                            title: CardItemIndividualWidget(
                              title: TextConstant.aboutInsurance,
                              subtitle: TextConstant.accessInformationAbout(
                                TextConstant.insurance,
                              ),
                              leadingIcon: IconConstant.shieldLockedSolid,
                              isTrailing: false,
                            ),
                            children: [
                              const DividerDefault(thickness: 0.2, height: 1),

                              Padding(
                                padding: EdgeInsetsGeometry.only(
                                  bottom: SizeToken.lg,
                                  left: SizeToken.md,
                                  right: SizeToken.md,
                                  top: SizeToken.md,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextBodyB1Dark(
                                      text: TextConstant.simpleExplanationSafe,
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.xs,
                                      children: [
                                        SizedBox(height: SizeToken.md),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              spacing: SizeToken.md,
                                              children: [
                                                TextLabelL4Dark(
                                                  text: TextConstant
                                                      .thirdPartyLiabilyInsuranceTitle,
                                                ),
                                                TextBodyB1Dark(
                                                  text: TextConstant
                                                      .thirdPartyLiabilyInsuranceDescriptionFirst,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: SizeToken.sm,
                                          ),
                                          child: Table(
                                            columnWidths: const {
                                              0: FlexColumnWidth(2),
                                              1: FlexColumnWidth(3),
                                            },
                                            defaultVerticalAlignment:
                                                TableCellVerticalAlignment
                                                    .middle,
                                            border: TableBorder.all(
                                              color: ColorToken.dark,
                                              width: 0.5,
                                            ),
                                            children: [
                                              TableRow(
                                                decoration: BoxDecoration(
                                                  color: ColorToken.semiSuccess,
                                                ),
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .monthlyValue,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: '158,00 €',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text:
                                                          TextConstant.toBegin,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text: '79,00 €',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant.after,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text:
                                                          TextConstant.afterSafeDescribe(
                                                            '39,50',
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        TextBodyB1Dark(
                                          text: TextConstant
                                              .thirdPartyLiabilyInsuranceDescriptionSecundary,
                                        ),
                                        SizedBox(height: SizeToken.xs),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              spacing: SizeToken.md,
                                              children: [
                                                TextLabelL4Dark(
                                                  text: TextConstant
                                                      .allRisksInsuranceTitle,
                                                ),
                                                TextBodyB1Dark(
                                                  text: TextConstant
                                                      .allRisksInsuranceDescription,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: SizeToken.sm,
                                          ),
                                          child: Table(
                                            columnWidths: const {
                                              0: FlexColumnWidth(2),
                                              1: FlexColumnWidth(3),
                                            },
                                            defaultVerticalAlignment:
                                                TableCellVerticalAlignment
                                                    .middle,
                                            border: TableBorder.all(
                                              color: ColorToken.dark,
                                              width: 0.5,
                                            ),
                                            children: [
                                              TableRow(
                                                decoration: BoxDecoration(
                                                  color: ColorToken.semiPrimary,
                                                ),
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text:
                                                          TextConstant.coverage,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .franchiseCondition,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .brokenGlass,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text:
                                                          TextConstant.upToValue(
                                                            '750',
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .theftRobbery,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text:
                                                          TextConstant.franchiseValue(
                                                            '0',
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .fireLightningExplosion,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text:
                                                          TextConstant.franchiseValue(
                                                            '4',
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .naturalPhenomena,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text:
                                                          TextConstant.franchiseValue(
                                                            '4',
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .actsVandalism,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text:
                                                          TextConstant.franchiseValue(
                                                            '4',
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              TableRow(
                                                children: [
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextLabelL4Dark(
                                                      text: TextConstant
                                                          .impactCollisionRollover,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.all(
                                                      SizeToken.sm,
                                                    ),
                                                    child: TextBodyB1Dark(
                                                      text:
                                                          TextConstant.franchisePolicyConditionsValue(
                                                            '4',
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: SizeToken.md),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: SizeToken.md,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            TextLabelL4Dark(
                                              text: TextConstant.quickSummary,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: SizeToken.xs),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: SizeToken.sm,
                                      ),
                                      child: Table(
                                        columnWidths: const {
                                          0: FlexColumnWidth(2),
                                          1: FlexColumnWidth(3),
                                        },
                                        defaultVerticalAlignment:
                                            TableCellVerticalAlignment.middle,
                                        border: TableBorder.all(
                                          color: ColorToken.dark,
                                          width: 0.5,
                                        ),
                                        children: [
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.semiSuccess,
                                                  padding: EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextLabelL4Dark(
                                                    text: TextConstant
                                                        .thirdParties,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: TextConstant
                                                      .youCausedAccidentThirdParties,
                                                ),
                                              ),
                                            ],
                                          ),
                                          TableRow(
                                            children: [
                                              TableCell(
                                                verticalAlignment:
                                                    TableCellVerticalAlignment
                                                        .fill,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  color: ColorToken.semiPrimary,
                                                  padding: EdgeInsets.all(
                                                    SizeToken.sm,
                                                  ),
                                                  child: TextLabelL4Dark(
                                                    text: TextConstant.allRisks,
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.all(
                                                  SizeToken.sm,
                                                ),
                                                child: TextBodyB1Dark(
                                                  text: TextConstant
                                                      .youCausedAccidentAllRisks,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: SizeToken.xs),
                                    TextBodyB1Dark(
                                      text: TextConstant.importantAllRiscks,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: SizeToken.lg),
            ],
          ),
        ),
      ),
    );
  }
}
