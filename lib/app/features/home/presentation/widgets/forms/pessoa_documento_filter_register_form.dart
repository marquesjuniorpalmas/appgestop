// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';

class PessoaDocumentoFilterRegisterForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController documentTypeEC;
  final TextEditingController observationEC;
  final SelectInputController selectInputControllerDocumentType;
  final List<int> expectedIds;
  final bool insurance;
  PessoaDocumentoFilterRegisterForm({
    super.key,
    required this.formKey,
    required this.documentTypeEC,
    required this.observationEC,
    required this.selectInputControllerDocumentType,
    required this.expectedIds,
    required this.insurance,
  });

  final uploadController = Injector.get<LocalUploadController>();
  final localUploadController = Injector.get<LocalUploadController>();
  final tipoDocumentoController = Injector.get<TipoDocumentoController>();
  final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: SizeToken.lg,
        children: [
          Observer(
            builder: (context) {
              final todosDocumentos =
                  tipoDocumentoController.documentTypes ?? [];
              final enviados =
                  pessoaDocumentoController.personDocumentsActived ?? [];

              final docsEsperados = todosDocumentos
                  .where((doc) => expectedIds.contains(doc.id))
                  .toList();

              final disponiveisParaEnvio = docsEsperados.where((docEsperado) {
                if (docEsperado.id == 29) {
                  return true;
                }
                final documentoEnviado = enviados
                    .where((doc) => doc.tipoDocumentosId == docEsperado.id)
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

              final itemsNomes = disponiveisParaEnvio
                  .map((e) => e.nome)
                  .whereType<String>()
                  .toSet()
                  .toList();

              if (selectInputControllerDocumentType.valueItem == null &&
                  itemsNomes.isNotEmpty) {
                final primeiroItem = itemsNomes.first;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (selectInputControllerDocumentType.valueItem == null) {
                    selectInputControllerDocumentType.selectItem(primeiroItem);
                    documentTypeEC.text = primeiroItem;
                  }
                });
              }

              final trimmedDocValue = selectInputControllerDocumentType
                  .valueItem
                  ?.toString()
                  .trim();

              final currentValue =
                  (trimmedDocValue != null &&
                      itemsNomes.contains(trimmedDocValue))
                  ? trimmedDocValue
                  : null;

              return SelectForm(
                isLoading: tipoDocumentoController.isLoading,
                prefixIcon: IconConstant.arrowDropDownCircle,
                labelText: TextConstant.documentType,
                errorShadow: false,
                value: currentValue,
                hintText: TextConstant.select,
                controller: documentTypeEC,
                textInputAction: TextInputAction.next,
                items: itemsNomes
                    .map(
                      (item) => DropdownMenuItem<String>(
                        value: item,
                        child: TextBodyB1Dark(text: item),
                      ),
                    )
                    .toList(),
                validator: Validatorless.required(TextConstant.fieldError),
                onChanged: (value) {
                  selectInputControllerDocumentType.selectItem(value);
                  documentTypeEC.text = value ?? '';
                },
              );
            },
          ),

          Observer(
            builder: (context) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SizeToken.sm,
                children: [
                  InputUploadMedia(
                    nameSelectFile: TextConstant.fileSelected,
                    onTapClose: () => localUploadController.removeMedia(),
                    iconClose: IconConstant.close,
                    file: uploadController.selectedFile,
                    fileName: uploadController.fileName,
                    onTap: () {
                      if (insurance) {
                        uploadController.pickImageFromCamera();
                      } else {
                        showCustomModalBottomSheet(
                          context: context,
                          builder: (context) => ModalSheet(
                            cancelText: TextConstant.openCamera,
                            continueText: TextConstant.openFiles,
                            alternativeText: TextConstant.openLibrary,
                            iconBannerLeft: IconConstant.photoCamera,
                            iconBannerRigth: IconConstant.folder,
                            iconBannerCenter: IconConstant.photoLibrary,
                            cancelOnTap: () {
                              uploadController.pickImageFromCamera();
                              context.pop();
                            },
                            alternativeOnTap: () {
                              uploadController.pickImageFromGallery();
                              context.pop();
                            },
                            continueOnTap: () {
                              uploadController.uploadMedia();
                              context.pop();
                            },
                          ),
                        );
                      }
                    },
                    labelText: TextConstant.fileFieldTitle,
                    hintText: TextConstant.uploadMedia,
                    subHintText: TextConstant.acceptedFileFormats,
                    iconImageUpload: ImageConstant.cameraFront,
                    isPdf: uploadController.isPdf,
                  ),
                  if (!uploadController.isSizeValid)
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: TextConstant.maxSizeFile,
                            style: Style.l6(color: ColorToken.danger),
                          ),
                        ],
                      ),
                    ),
                  if (localUploadController.isClicked)
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: TextConstant.fieldError,
                            style: Style.l6(color: ColorToken.danger),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
          InputForm(
            labelText: TextConstant.observationFieldTitle,
            hintText: TextConstant.observationFieldDescription,
            controller: observationEC,
            textInputAction: TextInputAction.done,
            maxLines: 5,
          ),
        ],
      ),
    );
  }
}
