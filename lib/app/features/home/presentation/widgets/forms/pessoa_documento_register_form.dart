// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:flutter/material.dart';
// import 'package:flutter_getit/flutter_getit.dart';
// import 'package:flutter_mobx/flutter_mobx.dart';
// import 'package:go_router/go_router.dart';
// import 'package:uikit/uikit.dart';
// import 'package:validatorless/validatorless.dart';

// import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
// import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
// import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
// import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
// import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
// import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';

// class PessoaDocumentoRegisterForm extends StatelessWidget {
//   final GlobalKey<FormState> formKey;
//   final TextEditingController categoryDocumentTypeEC;
//   final TextEditingController documentTypeEC;
//   final TextEditingController observationEC;
//   final localUploadController = Injector.get<LocalUploadController>();
//   final List<String>? listCategoryDocumentType;
//   final bool isLoadingCategory;

//   final uploadController = Injector.get<LocalUploadController>();
//   final SelectInputController selectInputControllerCategoryDocumentType;
//   final SelectInputController selectInputControllerDocumentType;

//   final tipoDocumentoController = Injector.get<TipoDocumentoController>();

//   PessoaDocumentoRegisterForm({
//     super.key,
//     required this.formKey,
//     required this.categoryDocumentTypeEC,
//     required this.documentTypeEC,
//     required this.observationEC,
//     this.listCategoryDocumentType,
//     required this.selectInputControllerCategoryDocumentType,
//     required this.selectInputControllerDocumentType,
//     required this.isLoadingCategory,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: formKey,
//       child: Column(
//         spacing: SizeToken.lg,
//         children: [
//           Observer(
//             builder: (context) {
//               final categoryItems = listCategoryDocumentType == null
//                   ? <String>[]
//                   : listCategoryDocumentType!
//                         .whereType<String>()
//                         .map((s) => s.trim())
//                         .where((s) => s.isNotEmpty)
//                         .toSet()
//                         .toList();

//               final trimmedCategoryValue =
//                   selectInputControllerCategoryDocumentType.valueItem
//                       ?.toString()
//                       .trim();
//               final currentCategoryValue =
//                   (trimmedCategoryValue != null &&
//                       categoryItems.contains(trimmedCategoryValue))
//                   ? trimmedCategoryValue
//                   : null;

//               return SelectForm(
//                 isLoading: isLoadingCategory,
//                 prefixIcon: IconConstant.arrowDropDownCircle,
//                 labelText: TextConstant.categoryDocumentoType,
//                 errorShadow: false,
//                 value: currentCategoryValue,
//                 hintText: TextConstant.select,
//                 controller: categoryDocumentTypeEC,
//                 textInputAction: TextInputAction.next,
//                 items: categoryItems
//                     .map(
//                       (String item) => DropdownMenuItem<String>(
//                         value: item,
//                         child: TextBodyB1Dark(text: item),
//                       ),
//                     )
//                     .toList(),
//                 validator: Validatorless.required(TextConstant.fieldError),
//                 onChanged: (value) {
//                   tipoDocumentoController.clear();
//                   final v = value?.trim();
//                   selectInputControllerCategoryDocumentType.selectItem(v);
//                   categoryDocumentTypeEC.text = v ?? '';

//                   selectInputControllerDocumentType.clear();
//                   documentTypeEC.clear();

//                   if (v != null && v.isNotEmpty) {
//                     tipoDocumentoController.listAllActiveByCategory(v);
//                   }

//                   if (categoryDocumentTypeEC.text.toLowerCase() ==
//                       'documento de seguro') {
//                     uploadController.removeMedia();
//                   }
//                 },
//               );
//             },
//           ),
//           Observer(
//             builder: (context) {
//               final items = tipoDocumentoController.documentTypes == null
//                   ? <String>[]
//                   : tipoDocumentoController.documentTypes!
//                         .map((e) => e.nome)
//                         .whereType<String>()
//                         .toSet()
//                         .toList();

//               final allSent = tipoDocumentoController.searched && items.isEmpty;

//               final trimmedDocValue = selectInputControllerDocumentType
//                   .valueItem
//                   ?.toString()
//                   .trim();

//               final currentValue =
//                   (trimmedDocValue != null && items.contains(trimmedDocValue))
//                   ? trimmedDocValue
//                   : null;

//               return SelectForm(
//                 isLoading: tipoDocumentoController.isLoading,
//                 enable:
//                     !tipoDocumentoController.isLoading &&
//                     selectInputControllerCategoryDocumentType.valueItem !=
//                         null &&
//                     selectInputControllerCategoryDocumentType.valueItem
//                         .toString()
//                         .isNotEmpty &&
//                     items.isNotEmpty,
//                 allSent: allSent,
//                 prefixIcon: allSent
//                     ? IconConstant.success
//                     : IconConstant.arrowDropDownCircle,
//                 labelText: TextConstant.documentType,
//                 errorShadow: false,
//                 value: currentValue,
//                 hintText: allSent
//                     ? TextConstant.checkAllDocuments
//                     : TextConstant.select,
//                 controller: documentTypeEC,
//                 textInputAction: TextInputAction.next,
//                 items: items
//                     .map(
//                       (item) => DropdownMenuItem<String>(
//                         value: item,
//                         child: TextBodyB1Dark(text: item),
//                       ),
//                     )
//                     .toList(),

//                 validator: Validatorless.required(TextConstant.fieldError),

//                 onChanged: (value) {
//                   selectInputControllerDocumentType.selectItem(value);
//                   documentTypeEC.text = value ?? '';
//                 },
//               );
//             },
//           ),
//           Observer(
//             builder: (context) {
//               return Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 spacing: SizeToken.sm,
//                 children: [
//                   InputUploadMedia(
//                     nameSelectFile: TextConstant.fileSelected,
//                     onTapClose: () => localUploadController.removeMedia(),
//                     iconClose: IconConstant.close,
//                     file: uploadController.selectedFile,
//                     fileName: uploadController.fileName,
//                     onTap: () {
//                       if (categoryDocumentTypeEC.text.toLowerCase() ==
//                           'documento de seguro') {
//                         uploadController.pickImageFromCamera();
//                       } else {
//                         showCustomModalBottomSheet(
//                           context: context,
//                           builder: (context) => ModalSheet(
//                             cancelText: TextConstant.openCamera,
//                             continueText: TextConstant.openFiles,
//                             iconBannerLeft: IconConstant.photoCamera,
//                             iconBannerRigth: IconConstant.folder,
//                             cancelOnTap: () {
//                               uploadController.pickImageFromCamera();
//                               context.pop();
//                             },
//                             continueOnTap: () {
//                               uploadController.uploadMedia();
//                               context.pop();
//                             },
//                           ),
//                         );
//                       }
//                     },
//                     labelText: TextConstant.fileFieldTitle,
//                     hintText: TextConstant.uploadMedia,
//                     subHintText: TextConstant.acceptedFileFormats,
//                     iconImageUpload: ImageConstant.cameraFront,
//                     isPdf: uploadController.isPdf,
//                   ),
//                   if (!uploadController.isSizeValid)
//                     Text.rich(
//                       TextSpan(
//                         children: [
//                           TextSpan(
//                             text: TextConstant.maxSizeFile,
//                             style: Style.l6(color: ColorToken.danger),
//                           ),
//                         ],
//                       ),
//                     ),
//                   if (localUploadController.isClicked)
//                     Text.rich(
//                       TextSpan(
//                         children: [
//                           TextSpan(
//                             text: TextConstant.fieldError,
//                             style: Style.l6(color: ColorToken.danger),
//                           ),
//                         ],
//                       ),
//                     ),
//                 ],
//               );
//             },
//           ),
//           InputForm(
//             labelText: TextConstant.observationFieldTitle,
//             hintText: TextConstant.observationFieldDescription,
//             controller: observationEC,
//             textInputAction: TextInputAction.done,
//             maxLines: 5,
//           ),
//         ],
//       ),
//     );
//   }
// }
