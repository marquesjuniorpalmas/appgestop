import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa/pessoa_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_pessoa/tipo_pessoa_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/card/card_group_personal_documents_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/card/card_group_personal_owner_documents_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/card/card_group_vehicle_documents_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/card/card_group_vehicle_owner_documents_widget.dart';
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
  final tipoPessoaController = Injector.get<TipoPessoaController>();
  final pessoaController = Injector.get<PessoaController>();

  final TextEditingController tipoPessoaTextController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await tipoDocumentoController.generalInformations();
    if (!mounted) return;
    await pessoaDocumentoController.listMeActived();
    await tipoPessoaController.listAllActive();
  }

  @override
  void dispose() {
    tipoPessoaTextController.dispose();
    super.dispose();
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButtonLargeDark(
                              onTap: () {
                                context.push('/home');
                              },
                              icon: IconConstant.arrowLeft,
                            ),
                            const SizedBox(width: SizeToken.sm),
                            TextHeadlineH2(text: TextConstant.documents),
                          ],
                        ),
                        const SizedBox(height: SizeToken.lg),
                        Observer(
                          builder: (context) {
                            final isLoading = tipoPessoaController.isLoading;
                            final tipoPessoas =
                                tipoPessoaController.tipoPessoas ?? [];

                            tipoDocumentoController.getPersonTypeDefault(
                              tipoPessoas,
                            );

                            final dropdownItems = tipoPessoas.map((tipo) {
                              return DropdownMenuItem<String>(
                                value: tipo.nome,
                                child: Text(tipo.nome),
                              );
                            }).toList();

                            return SelectForm(
                              value: tipoDocumentoController
                                  .selectedTipoPessoaNome,
                              labelText: TextConstant.alterPersonType,
                              sufixIcon: IconConstant.arrowDropDownCircle,
                              hintText: isLoading
                                  ? TextConstant.loading
                                  : TextConstant.selectPersonType,
                              controller: tipoPessoaTextController,
                              textInputAction: TextInputAction.done,
                              isLoading: isLoading,
                              enable: !isLoading && tipoPessoas.isNotEmpty,
                              items: dropdownItems,
                              onChanged: (value) async {
                                if (value == null) return;

                                final selectedTipo = tipoPessoas.firstWhere(
                                  (tipo) => tipo.nome == value,
                                );

                                tipoDocumentoController.selectedTipoPessoaId =
                                    selectedTipo.id;
                                tipoDocumentoController.selectedTipoPessoaNome =
                                    value;
                                tipoPessoaTextController.text = value;

                                await pessoaController.updatePersonType(
                                  selectedTipo.id,
                                );
                                init();
                              },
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
              Observer(
                builder: (context) {
                  if (tipoDocumentoController.isLoading) {
                    return Container(
                      height: 300,
                      alignment: Alignment.center,
                      child: CircularProgressIndicator());
                  }
                  if (tipoDocumentoController.generalDocumentType?.personType ==
                      9) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CardGroupPersonalDocumentsWidget(),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: SizeToken.lg,
                            bottom: SizeToken.lg,
                          ),
                          child: DividerDefault(),
                        ),
                      ],
                    );
                  } else if (tipoDocumentoController
                          .generalDocumentType
                          ?.personType ==
                      7) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CardGroupPersonalOwnerDocumentsWidget(),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: SizeToken.lg,
                            bottom: SizeToken.xs,
                          ),
                          child: DividerDefault(),
                        ),
                        CardGroupVehicleOwnerDocumentsWidget(),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: SizeToken.lg,
                            bottom: SizeToken.lg,
                          ),
                          child: DividerDefault(),
                        ),
                      ],
                    );
                  }
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                    ],
                  );
                },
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
