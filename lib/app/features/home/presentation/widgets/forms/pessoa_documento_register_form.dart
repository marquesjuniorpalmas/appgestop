// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/list/list_type_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class PessoaDocumentoRegisterForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController documentTypeEC;
  final TextEditingController observationEC;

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
                labelText: TextConstant.documentType,
                value: selectInputController.valueItem,
                hintText: TextConstant.select,
                controller: documentTypeEC,
                textInputAction: TextInputAction.next,
                items: ListTypeConstant.documentType.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: TextLabelL3Dark(text: item),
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
                spacing: SizeToken.xxs,
                children: [
                  InputUploadMedia(
                    file: uploadController.selectedFile,
                    onTap: () {
                      showCustomModalBottomSheet(
                        context: context,
                        builder: (context) => ModalSheet(
                          cancelText: TextConstant.camera,
                          continueText: TextConstant.files,
                          cancelcontinueOnTap: () {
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
                    icon: IconConstant.upload,
                    isPdf: uploadController.isPdf,
                  ),
                  uploadController.isSizeValid
                      ? SizedBox.shrink()
                      : TextBodyB2Danger(text: TextConstant.maxSizeFile),
                ],
              );
            },
          ),
          InputForm(
            labelText: TextConstant.observationFieldTitle,
            hintText: TextConstant.observationFieldDescription,
            controller: observationEC,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
    );
  }
}
