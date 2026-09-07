import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa/pessoa_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';
import 'package:uikit/uikit.dart';

class TvdeCardDocumentPage extends StatefulWidget {
  const TvdeCardDocumentPage({super.key});

  @override
  State<TvdeCardDocumentPage> createState() => _TvdeCardDocumentPageState();
}

class _TvdeCardDocumentPageState extends State<TvdeCardDocumentPage> {
  final pessoaController = Injector.get<PessoaController>();
  final shareController = Injector.get<ShareService>();

  @override
  void initState() {
    super.initState();
    pessoaController.showTvdeCard();
  }

  @override
  void dispose() {
    pessoaController.clean();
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
        child: Observer(
          builder: (context) {
            final isLoading = pessoaController.isLoading;
            final isServerError = pessoaController.isServerError;

            final cartaoPath = pessoaController.person?.cartaoTvdeImagem;
            final url = (cartaoPath != null && cartaoPath.isNotEmpty)
                ? "${ApiBackend.baseWebApp}/$cartaoPath"
                : "";
            final isPdfFile = _isPdf(url);

            return Column(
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
                                text: TextConstant.tvdeCompanyCard,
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
                              (isLoading || url.isEmpty)
                                  ? null
                                  : await shareController.downloadFileFromUrl(
                                      url,
                                    );
                            },
                            icon: IconConstant.download,
                          ),
                          IconButtonLargeDark(
                            onTap: () async {
                              (isLoading || url.isEmpty)
                                  ? null
                                  : await shareController.shareFileFromUrl(url);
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
                  child: _buildBody(isLoading, isServerError, url, isPdfFile),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(
    bool isLoading,
    bool isServerError,
    String url,
    bool isPdfFile,
  ) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (isServerError) {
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
    }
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
          documentLoaderBuilder: (_) =>
              const Center(child: CircularProgressIndicator()),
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
  // Widget _buildBody({
  //   required bool isLoading,
  //   required bool isServerError,
  //   required String url,
  //   required bool isPdfFile,
  // }) {
  //   if (isLoading) {
  //     return const Center(child: CircularProgressIndicator());
  //   }

  //   if (isServerError) {
  //     return Padding(
  //       padding: const EdgeInsets.all(SizeToken.md),
  //       child: Center(
  //         child: FittedBox(
  //           fit: BoxFit.scaleDown,
  //           child: BannerDefault(
  //             image: ImageConstant.serverError,
  //             text: TextConstant.serverError,
  //           ),
  //         ),
  //       ),
  //     );
  //   }

  //   if (url.isEmpty || isPdfFile) {
  //     return Padding(
  //       padding: const EdgeInsets.all(SizeToken.md),
  //       child: Center(
  //         child: FittedBox(
  //           fit: BoxFit.scaleDown,
  //           child: BannerDefault(
  //             image: ImageConstant.empty,
  //             text: TextConstant.errorLoadingFileMessage,
  //           ),
  //         ),
  //       ),
  //     );
  //   }

  //   return InteractiveViewer(
  //     child: Image.network(
  //       url,
  //       fit: BoxFit.contain,
  //       loadingBuilder: (context, child, loadingProgress) {
  //         if (loadingProgress == null) return child;
  //         return const Center(child: CircularProgressIndicator());
  //       },
  //       errorBuilder: (_, __, ___) => Padding(
  //         padding: const EdgeInsets.all(SizeToken.md),
  //         child: Center(
  //           child: FittedBox(
  //             fit: BoxFit.scaleDown,
  //             child: BannerDefault(
  //               image: ImageConstant.serverError,
  //               text: TextConstant.serverError,
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
}
