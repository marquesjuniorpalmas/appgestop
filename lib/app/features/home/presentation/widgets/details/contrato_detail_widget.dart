// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/signature/signature_upload_controller.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_entity.dart';
import 'package:gestop/app/features/home/domain/params/contrato/contrato_register_signature_param.dart';
import 'package:gestop/app/features/home/presentation/controller/contrato/contrato_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:pdfx/pdfx.dart';
import 'package:signature/signature.dart';
import 'package:uikit/uikit.dart';

class ContratoDetailWidget extends StatefulWidget {
  final ContratoEntity param;
  const ContratoDetailWidget({super.key, required this.param});

  @override
  State<ContratoDetailWidget> createState() => _ContratoDetailWidgetState();
}

class _ContratoDetailWidgetState extends State<ContratoDetailWidget> {
  final contratoController = Injector.get<ContratoController>();
  final shareService = Injector.get<ShareService>();
  final signatureUploadController = Injector.get<SignatureUploadController>();
  PdfControllerPinch? pdfController;

  @override
  void initState() {
    super.initState();
    contratoController.getPdfByContratoId(widget.param.id);
  }

  @override
  void dispose() {
    pdfController?.dispose();
    contratoController.cleanPDF();
    super.dispose();
  }

  void initPdfController(Uint8List bytes) {
    pdfController ??= PdfControllerPinch(document: PdfDocument.openData(bytes));
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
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
                          onTap: () {
                            context.push('/document/contract');
                          },
                          icon: IconConstant.arrowLeft,
                        ),
                        const SizedBox(width: SizeToken.sm),
                        Expanded(
                          child: TextHeadlineH2(
                            text: widget.param.template.nome,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: SizeToken.xs,
                    children: [
                      IconButtonLargeDark(
                        onTap: () async {
                          final bytes = contratoController.pdfFile;
                          if (bytes != null && bytes.isNotEmpty) {
                            await shareService.downloadPdf(
                              bytes,
                              'contrato_${widget.param.id}',
                            );
                          }
                        },
                        icon: IconConstant.download,
                      ),
                      IconButtonLargeDark(
                        onTap: () async {
                          final bytes = contratoController.pdfFile;
                          if (bytes != null && bytes.isNotEmpty) {
                            await shareService.sharePdf(
                              bytes,
                              'contrato_${widget.param.id}',
                            );
                          }
                        },
                        icon: IconConstant.share,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: SizeToken.md),
              child: const DividerDefault(),
            ),
            Observer(
              builder: (context) {
                if (widget.param.template.id == 4) {
                  return Padding(
                    padding: const EdgeInsets.all(SizeToken.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ContentDefault(
                          child: TextLabelL2Danger(
                            text: TextConstant
                                .noticeContractDeclarationInspection,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: SizeToken.sm),
                          child: const DividerDefault(),
                        ),
                      ],
                    ),
                  );
                }
                return SizedBox.shrink();
              },
            ),

            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Observer(
                      builder: (context) {
                        if (contratoController.isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (contratoController.isServerError) {
                          return BannerDefault(
                            image: ImageConstant.serverError,
                            text: TextConstant.serverError,
                          );
                        }

                        final pdfBytes = contratoController.pdfFile;

                        if (pdfBytes == null || pdfBytes.isEmpty) {
                          return BannerDefault(
                            image: ImageConstant.empty,
                            text: TextConstant.errorLoadingFileMessage,
                          );
                        }

                        initPdfController(pdfBytes);

                        return PdfViewPinch(
                          controller: pdfController!,
                          scrollDirection: Axis.vertical,
                        );
                      },
                    ),
                  ),
                  if (widget.param.situacao.id != 5 &&
                      widget.param.template.id != 4)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: EdgeInsets.only(
                          left: SizeToken.lg,
                          right: SizeToken.lg,
                          top: SizeToken.md,
                          bottom: SizeToken.md + bottomPadding,
                        ),
                        decoration: BoxDecoration(
                          color: ColorToken.light,
                          boxShadow: [
                            BoxShadow(
                              color: ColorToken.dark.withValues(alpha: 0.2),
                              blurRadius: 16,
                            ),
                          ],
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          child: ButtonSmallDark(
                            icon: IconConstant.stylusNote,
                            text: TextConstant.signContract,
                            isLoading: false,
                            onPressed: () {
                              showModalBottomSheet(
                                isScrollControlled: true,
                                context: context,
                                builder: (context) => Observer(
                                  builder: (context) {
                                    return ModalSheet(
                                      iconCancel: IconConstant.mop,
                                      iconBack: IconConstant.arrowLeft,
                                      progressIsDark: true,
                                      title: TextConstant.drawYourSignature,
                                      description: SizedBox(
                                        height: 300,
                                        child: Observer(
                                          builder: (context) {
                                            return Signature(
                                              controller:
                                                  signatureUploadController
                                                      .signatureController,
                                              backgroundColor: ColorToken.light,
                                            );
                                          },
                                        ),
                                      ),
                                      isLoading: contratoController.isLoading,
                                      cancelText: TextConstant.clean,
                                      continueText: TextConstant.toSing,
                                      cancelOnTap: () {
                                        signatureUploadController
                                            .clearSignature();
                                        signatureUploadController.clearCache();
                                      },
                                      continueOnTap: () async {
                                        final file = await signatureUploadController
                                            .saveSignature(
                                              fileNamePrefix:
                                                  'contrato_${widget.param.id}',
                                            );

                                        if (file == null) {
                                          return;
                                        }

                                        showModalBottomSheet(
                                          context: context,
                                          builder: (context) => Observer(
                                            builder: (context) {
                                              return ModalSheet(
                                                iconBack:
                                                    IconConstant.arrowLeft,
                                                progressIsDark: true,
                                                title: TextConstant
                                                    .confirmSignatureTitle,
                                                description: TextBodyB1SemiDark(
                                                  text: TextConstant
                                                      .confirmSignatureMessage,
                                                ),
                                                isLoading: contratoController
                                                    .isLoading,
                                                cancelText: TextConstant.cancel,
                                                continueText:
                                                    TextConstant.confirm,
                                                cancelOnTap: () {
                                                  context.pop();
                                                },
                                                continueOnTap: () async {
                                                  final param =
                                                      ContratoRegisterSignatureParam(
                                                        id: widget.param.id,
                                                        assinatura: file,
                                                      );

                                                  await contratoController
                                                      .registerSignatureMe(
                                                        param,
                                                      );

                                                  if (context.mounted &&
                                                      !contratoController
                                                          .isLoading) {
                                                    context.pop();
                                                    context.pop();
                                                    context.pop();
                                                    await contratoController
                                                        .listAllMe();
                                                  }
                                                },
                                              );
                                            },
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
