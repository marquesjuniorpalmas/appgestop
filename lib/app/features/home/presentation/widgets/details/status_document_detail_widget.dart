// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:go_router/go_router.dart';
import 'package:pdfx/pdfx.dart';
import 'package:uikit/uikit.dart';
import 'package:internet_file/internet_file.dart';

class StatusDocumentDetailWidget extends StatelessWidget {
  final PessoaDocumentoEntity param;

  const StatusDocumentDetailWidget({super.key, required this.param});

  bool _isPdf(String path) {
    final cleanPath = path.split('?').first;
    return cleanPath.toLowerCase().endsWith('.pdf');
  }

  @override
  Widget build(BuildContext context) {
    final shareController = Injector.get<ShareService>();
    final url = "${ApiBackend.baseWebApp}/${param.caminho}";
    final isPdfFile = _isPdf(url);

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
                          onTap: () => context.pop(),
                          icon: IconConstant.arrowLeft,
                        ),
                        const SizedBox(width: SizeToken.sm),
                        Expanded(
                          child: TextHeadlineH2(
                            text: '${param.tipoDocumentoNome}',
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
                          if (url.isNotEmpty) {
                            await shareController.downloadFileFromUrl(url);
                          }
                        },
                        icon: IconConstant.download,
                      ),
                      IconButtonLargeDark(
                        onTap: () async {
                          if (url.isNotEmpty) {
                            await shareController.shareFileFromUrl(url);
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
            Expanded(child: _buildBody(url, isPdfFile)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(String url, bool isPdfFile) {
    if (url.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(SizeToken.md),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: BannerDefault(
              image: ImageConstant.empty,
              text: TextConstant.errorLoadingFileMessage,
            ),
          ),
        ),
      );
    }

    if (isPdfFile) {
      return PdfViewPinch(
        controller: PdfControllerPinch(
          document: PdfDocument.openData(InternetFile.get(url)),
        ),
        builders: PdfViewPinchBuilders<DefaultBuilderOptions>(
          options: const DefaultBuilderOptions(),
          documentLoaderBuilder: (_) => const Center(
            child: CircularProgressIndicator(),
          ),
          errorBuilder: (_, __) => Padding(
            padding: const EdgeInsets.all(SizeToken.md),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: BannerDefault(
                  image: ImageConstant.serverError,
                  text: TextConstant.serverError,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return InteractiveViewer(
      child: Image.network(
        url,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (_, __, ___) => Padding(
          padding: const EdgeInsets.all(SizeToken.md),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: BannerDefault(
                image: ImageConstant.serverError,
                text: TextConstant.serverError,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
