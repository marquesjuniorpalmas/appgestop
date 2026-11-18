// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/conta/conta_controller.dart';

class ContaRegisterForm extends StatelessWidget {
  final int? id;
  final GlobalKey<FormState> formKey;

  final TextEditingController invoiceDateEC;
  final TextEditingController invoiceNumberEC;
  final TextEditingController totalValueEC;
  final TextEditingController vatAmountEC;
  final TextEditingController vatRateEC;
  final TextEditingController issuerTaxIdEC;
  final TextEditingController customerTaxIdEC;
  final TextEditingController documentTypeEC;
  final TextEditingController observationEC;

  final Future<void> Function() clearForm;

  ContaRegisterForm({
    super.key,
    this.id,
    required this.formKey,
    required this.invoiceDateEC,
    required this.invoiceNumberEC,
    required this.totalValueEC,
    required this.vatAmountEC,
    required this.vatRateEC,
    required this.issuerTaxIdEC,
    required this.customerTaxIdEC,
    required this.documentTypeEC,
    required this.observationEC,
    required this.clearForm,
  });

  final localUploadController = Injector.get<LocalUploadController>();
  final contaController = Injector.get<ContaController>();

  Future<void> autoReadWrite() async {
    if (id != null) {
      return;
    }

    await contaController.readDocsIa(localUploadController.file!);
    final param = contaController.contaReadIaParam;

    if (param != null) {
      String formattedDate = '';
      if (param.invoiceDate != null && param.invoiceDate!.isNotEmpty) {
        try {
          DateTime parsedDate = DateTime.parse(param.invoiceDate!);
          formattedDate = DateFormat(
            'dd/MM/yyyy \'às\' HH:mm:ss',
          ).format(parsedDate);
        } catch (e) {
          formattedDate = param.invoiceDate!;
        }
      }

      invoiceDateEC.text = formattedDate;
      invoiceNumberEC.text = param.invoiceNumber ?? '';
      totalValueEC.text = param.totalValue ?? '';
      vatAmountEC.text = param.vatAmount ?? '';
      vatRateEC.text = param.vatRate ?? '';
      issuerTaxIdEC.text = param.issuerTaxId ?? '';
      customerTaxIdEC.text = param.customerTaxId ?? '';
      documentTypeEC.text = param.tipo ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Observer(
        builder: (_) => Column(
          spacing: SizeToken.lg,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: SizeToken.sm,
              children: [
                InputUploadMedia(
                  nameSelectFile: TextConstant.fileSelected,
                  onTapClose: () async => await clearForm(),
                  iconClose: IconConstant.close,
                  file: localUploadController.selectedFile,
                  fileName: localUploadController.fileName,
                  onTap: () {
                    showCustomModalBottomSheet(
                      context: context,
                      builder: (context) => ModalSheet(
                        cancelText: TextConstant.openCamera,
                        alternativeText: TextConstant.openLibrary,
                        continueText: TextConstant.openFiles,
                        iconBannerLeft: IconConstant.photoCamera,
                        iconBannerCenter: IconConstant.photoLibrary,
                        iconBannerRigth: IconConstant.folder,
                        cancelOnTap: () async {
                          await clearForm();
                          await localUploadController.pickImageFromCamera(
                            isScanner: true,
                          );
                          context.pop();
                          if (localUploadController.fileName != null) {
                            await autoReadWrite();
                          }
                        },
                        alternativeOnTap: () async {
                          await clearForm();
                          await localUploadController.pickImageFromGallery();
                          context.pop();
                          if (localUploadController.fileName != null) {
                            await autoReadWrite();
                          }
                        },
                        continueOnTap: () async {
                          await clearForm();
                          await localUploadController.uploadMedia();
                          context.pop();
                          if (localUploadController.fileName != null) {
                            await autoReadWrite();
                          }
                        },
                      ),
                    );
                  },
                  labelText: TextConstant.fileFieldTitle,
                  hintText: TextConstant.uploadMedia,
                  subHintText: TextConstant.acceptedFileFormats,
                  iconImageUpload: ImageConstant.cameraFront,
                  isPdf: localUploadController.isPdf,
                ),
                if (!localUploadController.isSizeValid)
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
            ),
            Observer(
              builder: (_) {
                return Column(
                  spacing: SizeToken.sm,
                  children: [
                    InputForm(
                      labelText: TextConstant.number,
                      hintText: TextConstant.number,
                      controller: invoiceNumberEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.confirmationNumber,
                    ),
                    InputForm(
                      labelText: TextConstant.documentType,
                      hintText: TextConstant.documentType,
                      controller: documentTypeEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.receiptLong,
                    ),
                    InputForm(
                      labelText: TextConstant.date,
                      hintText: TextConstant.date,
                      controller: invoiceDateEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.calendarMonth,
                    ),
                    InputForm(
                      labelText: TextConstant.value,
                      hintText: TextConstant.value,
                      controller: totalValueEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.euroSymbol,
                    ),
                    InputForm(
                      labelText: TextConstant.ivaPorcent,
                      hintText: TextConstant.ivaPorcent,
                      controller: vatRateEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.percentDiscount,
                    ),
                    InputForm(
                      labelText: TextConstant.iva,
                      hintText: TextConstant.iva,
                      controller: vatAmountEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.euroSymbol,
                    ),
                    InputForm(
                      labelText: TextConstant.taxpayer,
                      hintText: TextConstant.taxpayer,
                      controller: issuerTaxIdEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.person,
                    ),
                    InputForm(
                      labelText: TextConstant.nif,
                      hintText: TextConstant.nif,
                      controller: customerTaxIdEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 1,
                      enable: false,
                      prefixIcon: IconConstant.domain,
                    ),
                    InputForm(
                      labelText: TextConstant.observationFieldTitle,
                      hintText: TextConstant.observationFieldAccountDescription,
                      controller: observationEC,
                      textInputAction: TextInputAction.done,
                      maxLines: 5,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
