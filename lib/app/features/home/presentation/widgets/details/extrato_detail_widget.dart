// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/acerto/extrato/extrato_acerto_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:pdfx/pdfx.dart';
import 'package:uikit/uikit.dart';

class ExtratoDetailWidget extends StatefulWidget {
  final int id;
  const ExtratoDetailWidget({super.key, required this.id});

  @override
  State<ExtratoDetailWidget> createState() => _ExtratoDetailWidgetState();
}

class _ExtratoDetailWidgetState extends State<ExtratoDetailWidget> {
  final extratoAcertoController = Injector.get<ExtratoAcertoController>();
  final shareService = Injector.get<ShareService>();
  PdfControllerPinch? pdfController;

  @override
  void initState() {
    super.initState();
    extratoAcertoController.getPdfByAcertoId(widget.id);
  }

  @override
  void didUpdateWidget(covariant ExtratoDetailWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.id != widget.id || extratoAcertoController.pdfFile == null) {
      pdfController?.dispose();
      pdfController = null;
      extratoAcertoController.cleanPDF();
      extratoAcertoController.getPdfByAcertoId(widget.id);
    }
  }

  @override
  void dispose() {
    pdfController?.dispose();
    extratoAcertoController.cleanPDF();
    super.dispose();
  }

  void initPdfController(Uint8List bytes) {
    pdfController ??= PdfControllerPinch(document: PdfDocument.openData(bytes));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                            context.push('/document/extract');
                          },
                          icon: IconConstant.arrowLeft,
                        ),
                        const SizedBox(width: SizeToken.sm),
                        Expanded(child: TextHeadlineH2(text: '#${widget.id}')),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: SizeToken.xs,
                    children: [
                      IconButtonLargeDark(
                        onTap: () async {
                          final bytes = extratoAcertoController.pdfFile;
                          if (bytes != null && bytes.isNotEmpty) {
                            await shareService.downloadPdf(
                              bytes,
                              'extrato_${widget.id}',
                            );
                          }
                        },
                        icon: IconConstant.download,
                      ),
                      IconButtonLargeDark(
                        onTap: () async {
                          final bytes = extratoAcertoController.pdfFile;
                          if (bytes != null && bytes.isNotEmpty) {
                            await shareService.sharePdf(
                              bytes,
                              'extrato_${widget.id}',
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

            Expanded(
              child: Observer(
                builder: (context) {
                  if (extratoAcertoController.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (extratoAcertoController.isServerError) {
                    return BannerDefault(
                      image: ImageConstant.serverError,
                      text: TextConstant.serverError,
                    );
                  }

                  final pdfBytes = extratoAcertoController.pdfFile;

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
          ],
        ),
      ),
    );
  }
}
