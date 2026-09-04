import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/card/card_group_personal_documents_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/card/card_group_vehicle_documents_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/label/label_group_status_icon_text_widget.dart';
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
                                leadingIcon: IconConstant.directorySync,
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
              CardGroupPersonalDocumentsWidget(),
              Padding(
                padding: const EdgeInsets.only(
                  top: SizeToken.lg,
                  bottom: SizeToken.xs,
                ),
                child: DividerDefault(),
              ),
              CardGroupVehicleDocumentsWidget(),
              Padding(
                padding: const EdgeInsets.only(
                  top: SizeToken.lg,
                  bottom: SizeToken.lg,
                ),
                child: DividerDefault(),
              ),
              LabelGroupStatusIconTextWidget(),
              SizedBox(height: 120),
            ],
          ),
        ),
      ),
      floatingActionButton: SizedBox(
        width: 100,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: SizeToken.xxs,
          children: [
            FloatingActionButton(
              onPressed: () => context.push('/document/register'),
              elevation: 1,
              focusColor: ColorToken.dark.withValues(alpha: 0.25),
              shape: const CircleBorder(),
              child: IconSuperLargeLight(icon: IconConstant.add),
            ),
            TextLabelL6Dark(
              text: TextConstant.sendDocuments,
              isCenter: true,
              dropShadow: true,
              dropShadowColor: ColorToken.neutral,
            ),
          ],
        ),
      ),
    );
  }
}
