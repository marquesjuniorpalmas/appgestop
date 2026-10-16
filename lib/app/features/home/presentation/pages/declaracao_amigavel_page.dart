import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/utils/constants/docs/doc_constant.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:go_router/go_router.dart';
import 'package:pdfx/pdfx.dart';
import 'package:uikit/uikit.dart';

class DeclaracaoAmigavelPage extends StatelessWidget {
  const DeclaracaoAmigavelPage({super.key});

  Future<Uint8List> _getAssetBytes() async {
    final byteData = await rootBundle.load(DocConstant.declaracaoAmigavel);
    return byteData.buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    final shareController = Injector.get<ShareService>();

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
                          onTap: () => context.push('/home'),
                          icon: IconConstant.arrowLeft,
                        ),
                        const SizedBox(width: SizeToken.sm),
                        Expanded(
                          child: TextHeadlineH2(
                            text: TextConstant.friendlyDeclaration,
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
                          final bytes = await _getAssetBytes();
                          await shareController.downloadPdf(
                            bytes,
                            'declaracao_amigavel',
                          );
                        },
                        icon: IconConstant.download,
                      ),
                      IconButtonLargeDark(
                        onTap: () async {
                          final bytes = await _getAssetBytes();
                          await shareController.sharePdf(
                            bytes,
                            'declaracao_amigavel',
                          );
                        },
                        icon: IconConstant.share,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: SizeToken.md),
              child: DividerDefault(),
            ),
            Expanded(
              child: PdfViewPinch(
                controller: PdfControllerPinch(
                  document: PdfDocument.openAsset(DocConstant.declaracaoAmigavel),
                ),
                builders: PdfViewPinchBuilders<DefaultBuilderOptions>(
                  options: const DefaultBuilderOptions(),
                  documentLoaderBuilder: (_) =>
                      const Center(child: CircularProgressIndicator()),
                  errorBuilder: (_, __) => Padding(
                    padding: const EdgeInsets.all(SizeToken.md),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: BannerDefault(
                          image: ImageConstant.serverError,
                          text: TextConstant.errorLoadingFileMessage,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}