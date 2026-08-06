import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/enums/document_status_enum.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/icon_status_document_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class DocumentPage extends StatefulWidget {
  const DocumentPage({super.key});

  @override
  State<DocumentPage> createState() => _DocumentPageState();
}

class _DocumentPageState extends State<DocumentPage> {
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => init(),
        child: LayoutBuilder(
          builder: (context, constraints) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Column(
                children: [
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: Column(
                      children: [
                        Observer(
                          builder: (context) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    IconButtonLargeDark(
                                      onTap: () {
                                        context.pop();
                                      },
                                      icon: IconConstant.arrowLeft,
                                    ),
                                    const SizedBox(width: SizeToken.sm),
                                    TextHeadlineH2(
                                      text: TextConstant.documents,
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: SizeToken.lg,
                      bottom: SizeToken.xs,
                    ),
                    child: DividerDefault(),
                  ),
                  ContentDefault(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SizeToken.xs,
                      children: [
                        TextButtonIconLargeSemiDark(
                          text: TextConstant.completeDocumentation,
                          icon: IconConstant.info,
                          isRightIcon: true,
                          messageTootip: TextConstant.completeDocumentation,
                        ),
                        Row(
                          spacing: SizeToken.xs,
                          children: [
                            Expanded(
                              child: CardNotificationSuccess(
                                title: '1',
                                subtitle: TextConstant.validatedCount(1),
                                leadingIcon: IconConstant.success,
                              ),
                            ),
                            Expanded(
                              child: CardNotificationWarning(
                                title: '1',
                                subtitle: TextConstant.underReview,
                                leadingIcon: IconConstant.schedule,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: SizeToken.xs,
                          children: [
                            Expanded(
                              child: CardNotificationDanger(
                                title: '1',
                                subtitle: TextConstant.pendingCount(1),
                                leadingIcon: IconConstant.error,
                              ),
                            ),
                            Expanded(
                              child: CardNotificationPrimary(
                                title: '1',
                                subtitle: TextConstant.expiredCount(1),
                                leadingIcon: IconConstant.timerOff,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: SizeToken.xs),
                        PercentIndicatorLinear(
                          percent: (8 / 11),
                          title: TextConstant.overallProgress,
                          legend: TextConstant.numberCompletedDocuments(8, 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: SizeToken.lg,
                  bottom: SizeToken.xs,
                ),
                child: DividerDefault(),
              ),
              ContentDefault(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: SizeToken.sm,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TextButtonIconLargeInfo(
                          text: TextConstant.personalDocuments,
                          icon: IconConstant.person,
                        ),
                        Expanded(
                          child: LabelTextInfo(
                            text: TextConstant.countDocuments(12),
                          ),
                        ),
                      ],
                    ),
                    CardItemMenuSuccess(
                      title: 'Comprovativo de morada',
                      subtitle: TextConstant.sendAt('10/11/2025'),
                      leadingIcon: IconConstant.idCard,
                      trailingIcon: IconConstant.arrowForwardIos,
                      status: IconStatusDocumentWidget(documentStatusEnum: DocumentStatusEnum.VALIDADO),
                    ),
                    CardItemMenuWarning(
                      title: 'Comprovativo de morada',
                      subtitle: TextConstant.sendAt('10/11/2025'),
                      leadingIcon: IconConstant.idCard,
                      trailingIcon: IconConstant.arrowForwardIos,
                      status: IconStatusDocumentWidget(documentStatusEnum: DocumentStatusEnum.EM_ANALISE),
                    ),
                    CardItemMenuDanger(
                      title: 'Comprovativo de morada',
                      subtitle: TextConstant.sendAt('10/11/2025'),
                      leadingIcon: IconConstant.idCard,
                      trailingIcon: IconConstant.arrowForwardIos,
                      status: IconStatusDocumentWidget(documentStatusEnum: DocumentStatusEnum.PENDENTE),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: SizeToken.lg,
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/document/register'),
        child: IconSuperLargeLight(icon: IconConstant.add),
      ),
    );
  }
}
