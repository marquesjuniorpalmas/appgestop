// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/list/list_type_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class PessoaDocumentoRegisterForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController documentTypeEC;
  final TextEditingController observationEC;
  final localUploadController = Injector.get<LocalUploadController>();

  PessoaDocumentoRegisterForm({
    super.key,
    required this.formKey,
    required this.documentTypeEC,
    required this.observationEC,
  });

  final uploadController = Injector.get<LocalUploadController>();
  final selectInputController = Injector.get<SelectInputController>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: SizeToken.lg,
        children: [
          Observer(
            builder: (context) {
              return SelectForm(
                prefixIcon: IconConstant.arrowDropDownCircle,
                labelText: TextConstant.documentType,
                errorShadow: false,
                value: selectInputController.valueItem,
                hintText: TextConstant.select,
                controller: documentTypeEC,
                textInputAction: TextInputAction.next,
                items: ListTypeConstant.documentType.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: TextBodyB1Dark(text: item),
                  );
                }).toList(),
                validator: Validatorless.required(TextConstant.fieldError),
                onChanged: (value) {
                  selectInputController.selectItem(value);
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
                      showCustomModalBottomSheet(
                        context: context,
                        builder: (context) => ModalSheet(
                          cancelText: TextConstant.openCamera,
                          continueText: TextConstant.openFiles,
                          iconBannerLeft: IconConstant.photoCamera,
                          iconBannerRigth: IconConstant.folder,
                          cancelOnTap: () {
                            uploadController.pickImageFromCamera();
                            context.pop();
                          },
                          continueOnTap: () {
                            uploadController.uploadMedia();
                            context.pop();
                          },
                        ),
                      );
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
