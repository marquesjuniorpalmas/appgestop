import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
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
  final tipoDocumentoController = Injector.get<TipoDocumentoController>();
  final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await tipoDocumentoController.generalInformations();
    if (!mounted) return;
    await pessoaDocumentoController.listMeActived();
  }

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
                    child: Observer(
                      builder: (context) {
                        final generalDoc =
                            tipoDocumentoController.generalDocumentType;
                        final total = generalDoc?.total ?? 0;
                        final validated = generalDoc?.validated ?? 0;
                        final underReview = generalDoc?.underReview ?? 0;
                        final expired = generalDoc?.expired ?? 0;
                        final sent = generalDoc?.sent ?? 0;
                        final pending = generalDoc?.pending ?? 0;
                    
                        final percentCalculated =
                            generalDoc != null && generalDoc.sent > 0
                            ? (sent / total).clamp(0.0, 1.0)
                            : 0.0;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: SizeToken.xs,
                          children: [
                            TextButtonIconLargeSemiDark(
                              text: TextConstant.completeDocumentation,
                              icon: IconConstant.info,
                              isRightIcon: true,
                              messageTootip:
                                  TextConstant.completeDocumentationInfo,
                              durationTootip: 90,
                            ),
                            Row(
                              spacing: SizeToken.xs,
                              children: [
                                Expanded(
                                  child: CardNotificationSuccess(
                                    title: generalDoc != null
                                        ? validated.toString()
                                        : "...",
                                    subtitle: TextConstant.validatedCount(1),
                                    leadingIcon: IconConstant.success,
                                  ),
                                ),
                                Expanded(
                                  child: CardNotificationWarning(
                                    title: generalDoc != null
                                        ? underReview.toString()
                                        : "...",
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
                                    title: generalDoc != null
                                        ? pending.toString()
                                        : "...",
                                    subtitle: TextConstant.pendingCount(1),
                                    leadingIcon: IconConstant.error,
                                  ),
                                ),
                                Expanded(
                                  child: CardNotificationPrimary(
                                    title: generalDoc != null
                                        ? expired.toString()
                                        : "...",
                                    subtitle: TextConstant.expiredCount(1),
                                    leadingIcon: IconConstant.directorySync,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: SizeToken.xs),
                            PercentIndicatorLinear(
                              percent: percentCalculated,
                              title: TextConstant.overallProgress,
                              legend: TextConstant.numberCompletedDocuments(
                                sent,
                                total,
                              ),
                            ),
                          ],
                        );
                      },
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
              SizedBox(height: SizeToken.lg),
            ],
          ),
        ),
      ),
    );
  }
}
