// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_entity.dart';
import 'package:gestop/app/features/home/presentation/widgets/forms/pessoa_documento_filter_register_form.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:gestop/app/features/home/presentation/controller/categoria_tipo_documento/categoria_tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';

class RegisterFilterDocumentPage extends StatefulWidget {
  final List<int> expectedIds;
  final bool insurance;
  const RegisterFilterDocumentPage({
    super.key,
    required this.expectedIds,
    this.insurance = false,
  });

  @override
  State<RegisterFilterDocumentPage> createState() =>
      _RegisterFilterDocumentPageState();
}

class _RegisterFilterDocumentPageState
    extends State<RegisterFilterDocumentPage> {
  final tipoDocumentoController = Injector.get<TipoDocumentoController>();
  final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();
  final localUploadController = Injector.get<LocalUploadController>();
  final SelectInputController selectDocumentController =
      SelectInputController();

  final formKey = GlobalKey<FormState>();
  final documentTypeEC = TextEditingController();
  final observationEC = TextEditingController();

  @override
  void initState() {
    super.initState();
    clearForm();
    init();
  }

  Future<void> init() async {
    await pessoaDocumentoController.listMeActived();

    final enviados = pessoaDocumentoController.personDocumentsActived ?? [];
    final pendentes = widget.expectedIds.where(
      (id) => !enviados.any((doc) => doc.tipoDocumentosId == id),
    );

    if (pendentes.isEmpty) {
      if (mounted) {
        context.pop();
      }
      return;
    }

    final categoriaController =
        Injector.get<CategoriaTipoDocumentoController>();
    await categoriaController.listAllActive();

    if (categoriaController.categoryDocumentTypes != null &&
        categoriaController.categoryDocumentTypes!.isNotEmpty) {
      final List<TipoDocumentoEntity> todosTipos = [];

      for (final cat in categoriaController.categoryDocumentTypes!) {
        final res = await tipoDocumentoController
            .tipoDocumentoViewmodel
            .tipoDocumentoRepository
            .listAllActiveByCategory(cat.nome);

        final lista = res.getOrNull();
        if (lista != null) {
          todosTipos.addAll(lista);
        }
      }

      tipoDocumentoController.tipoDocumentoViewmodel.documentTypes = todosTipos;
    }
  }

  @override
  void dispose() async{
    clearForm();
    documentTypeEC.dispose();
    observationEC.dispose();
    await tipoDocumentoController.generalInformations();
    await pessoaDocumentoController.listMeActived();
    super.dispose();
  }

  void clearForm() {
    selectDocumentController.clear();
    documentTypeEC.clear();
    observationEC.clear();
    localUploadController.clearCache();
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
                      spacing: SizeToken.lg,
                      children: [
                        Row(
                          children: [
                            IconButtonLargeDark(
                              onTap: () => context.pop(),
                              icon: IconConstant.arrowLeft,
                            ),
                            const SizedBox(width: SizeToken.sm),
                            TextHeadlineH2(text: TextConstant.documentData),
                          ],
                        ),
                        TextLabelL3Dark(text: TextConstant.fillOutFormWithFile),
                      ],
                    ),
                  ),
                  const SizedBox(height: SizeToken.sm),
                  DividerDefault(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: SizeToken.lg,
                      vertical: SizeToken.md,
                    ),
                    child: Column(
                      spacing: SizeToken.lg,
                      children: [
                        PessoaDocumentoFilterRegisterForm(
                          formKey: formKey,
                          documentTypeEC: documentTypeEC,
                          observationEC: observationEC,
                          selectInputControllerDocumentType:
                              selectDocumentController,
                          expectedIds: widget.expectedIds,
                          insurance: widget.insurance,
                        ),
                        Observer(
                          builder: (_) {
                            return SizedBox(
                              width: double.infinity,
                              child: ButtonSmallDark(
                                isLoading: pessoaDocumentoController.isLoading,
                                text: TextConstant.send,
                                onPressed: () async {
                                  await localUploadController.clicked();
                                  if ((formKey.currentState?.validate() ??
                                          false) &&
                                      localUploadController.file != null) {
                                    final data = PessoaDocumentoRegisterParam(
                                      observacao: observationEC.text,
                                      tipoDocumento: documentTypeEC.text,
                                      documento: localUploadController.file!,
                                    );
                                    try {
                                      await pessoaDocumentoController
                                          .registerMe(data);
                                    } finally {
                                      if (!pessoaDocumentoController
                                          .isLoading) {
                                        clearForm();
                                        if (mounted) context.pop();
                                      }
                                    }
                                  }
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
