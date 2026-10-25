// ignore_for_file: public_member_api_docs, sort_constructors_first, curly_braces_in_flow_control_structures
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
  final categoriaController = Injector.get<CategoriaTipoDocumentoController>();

  @override
  void initState() {
    super.initState();
    clearForm();
    init();
  }

  Future<void> init() async {
    await pessoaDocumentoController.listMeActived();
    await categoriaController.listAllActive();

    final enviados = pessoaDocumentoController.personDocumentsActived ?? [];
    final List<TipoDocumentoEntity> todosTipos = [];

    if (categoriaController.categoryDocumentTypes != null) {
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
    }

    final tiposFiltradosParaSelect = todosTipos.where((tipo) {
      if (!widget.expectedIds.contains(tipo.id)) {
        return false;
      }

      if (tipo.id == 29) {
        return true;
      }

      final documentoEnviado = enviados
          .where((doc) => doc.tipoDocumentosId == tipo.id)
          .firstOrNull;

      if (documentoEnviado == null) {
        return true;
      }

      if (documentoEnviado.statusDocumento?.trim().toLowerCase() ==
          'em análise') {
        return false;
      }

      return true;
    }).toList();

    tipoDocumentoController.tipoDocumentoViewmodel.documentTypes =
        tiposFiltradosParaSelect;

    if (tiposFiltradosParaSelect.isNotEmpty &&
        selectDocumentController.valueItem == null) {
      final primeiroNome = tiposFiltradosParaSelect.first.nome;
      if (primeiroNome.isNotEmpty) {
        selectDocumentController.selectItem(primeiroNome);
        documentTypeEC.text = primeiroNome;
      }
    }
  }

  @override
  void dispose() async {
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
                              onTap: () => context.push('/document'),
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
                                  if (pessoaDocumentoController.isLoading)
                                    return;

                                  await localUploadController.clicked();

                                  if ((formKey.currentState?.validate() ??
                                          false) &&
                                      localUploadController.file != null) {
                                    final data = PessoaDocumentoRegisterParam(
                                      observacao: observationEC.text,
                                      tipoDocumento: documentTypeEC.text,
                                      documento: localUploadController.file!,
                                    );

                                    await pessoaDocumentoController.registerMe(
                                      data,
                                    );

                                    if (!pessoaDocumentoController
                                        .isServerError) {
                                      clearForm();
                                      if (mounted) {
                                        context.push('/document');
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
