import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/status_document_detail_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/page_item/page_item_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/icon_status_document_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/label_status_document_widget.dart';
import 'package:uikit/uikit.dart';

class ListAllStatusDocumentsWidget extends StatelessWidget {
  ListAllStatusDocumentsWidget({super.key});

  final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (pessoaDocumentoController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (pessoaDocumentoController.isServerError) {
          return BannerDefault(
            image: ImageConstant.serverError,
            text: TextConstant.serverError,
          );
        }

        final personDocuments = pessoaDocumentoController.personDocuments;

        if (personDocuments == null || personDocuments.isEmpty) {
          return BannerDefault(
            image: ImageConstant.empty,
            text: TextConstant.emptyNofification,
          );
        }
        return Column(
          spacing: SizeToken.md,
          children: [
            Column(
              children: List.generate(personDocuments.length, (index) {
                final item = personDocuments[index];

                return Column(
                  children: [
                    const DividerDefault(height: 0),
                    InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              StatusDocumentDetailWidget(param: item),
                        ),
                      ),

                      child: ContentDefault(
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(
                            vertical: SizeToken.xs,
                          ),
                          title: TextLabelL4Dark(
                            text: item.tipoDocumentoNome.toString(),
                          ),
                          subtitle: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (item.observacao != null)
                                TextBodyB2Dark(
                                  text: item.observacao.toString(),
                                ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: SizeToken.xxs,
                                ),
                                child: LabelStatusDocumentWidget(
                                  statusId: item.statusId.toString(),
                                  status: item.status.toString(),
                                ),
                              ),
                            ],
                          ),
                          leading: IconStatusDocumentWidget(
                            statusId: item.statusId.toString(),
                          ),
                          trailing: IconMediumDark(
                            icon: IconConstant.arrowForwardIos,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
            PageItemWidget(
              totalPages: pessoaDocumentoController.totalPages,
              currentPage: pessoaDocumentoController.currentPage,
              onPressed: pessoaDocumentoController.changePage,
            ),
          ],
        );
      },
    );
  }
}
