// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/url_files/url_files_controller.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:uikit/uikit.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';

class StatusDocumentDetailWidget extends StatefulWidget {
  final PessoaDocumentoEntity param;

  const StatusDocumentDetailWidget({super.key, required this.param});

  @override
  State<StatusDocumentDetailWidget> createState() =>
      _StatusDocumentDetailWidgetState();
}

class _StatusDocumentDetailWidgetState
    extends State<StatusDocumentDetailWidget> {
  final urlFilesController = Injector.get<UrlFilesController>();
  final shareController = Injector.get<ShareService>();

  @override
  void dispose() {
    urlFilesController.reset();
    super.dispose();
  }

  bool _isPdf(String path) {
    final cleanPath = path.split('?').first;
    return cleanPath.toLowerCase().endsWith('.pdf');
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
                          onTap: () => context.pop(),
                          icon: IconConstant.arrowLeft,
                        ),
                        const SizedBox(width: SizeToken.sm),
                        Expanded(
                          child: TextHeadlineH2(
                            text: '${widget.param.tipoDocumentoNome}',
                          ),
                        ),
                      ],
                    ),
                  ),
                  Observer(
                    builder: (_) {
                      final caminho = widget.param.caminho;
                      final url = (caminho.isEmpty)
                          ? "${urlFilesController.currentUrl}/$caminho"
                          : "";
                      return Row(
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
                      );
                    },
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: SizeToken.md),
              child: DividerDefault(),
            ),
            Expanded(
              child: Observer(
                builder: (context) {
                  final caminho = widget.param.caminho;
                  final url = (caminho.isNotEmpty)
                      ? "${urlFilesController.currentUrl}/$caminho"
                      : "";
                  final isPdfFile = _isPdf(url);
                  return _buildBody(url, isPdfFile);
                },
              ),
            ),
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
        key: ValueKey(url),
        controller: PdfControllerPinch(
          document: PdfDocument.openData(InternetFile.get(url)),
        ),
        builders: PdfViewPinchBuilders<DefaultBuilderOptions>(
          options: const DefaultBuilderOptions(),
          documentLoaderBuilder: (_) =>
              const Center(child: CircularProgressIndicator()),
          errorBuilder: (_, __) {
            if (!urlFilesController.isUsingFallback) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                urlFilesController.tryFallbackUrl();
              });
              return const Center(child: CircularProgressIndicator());
            }

            return Padding(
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
            );
          },
        ),
      );
    }

    return InteractiveViewer(
      child: Image.network(
        url,
        key: ValueKey(url),
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (_, __, ___) {
          if (!urlFilesController.isUsingFallback) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              urlFilesController.tryFallbackUrl();
            });
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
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
          );
        },
      ),
    );
  }
}