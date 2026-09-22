// import 'package:flutter/material.dart';
// import 'package:flutter_getit/flutter_getit.dart';
// import 'package:flutter_mobx/flutter_mobx.dart';
// import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
// import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
// import 'package:gestop/app/core/controllers/user/user_controller.dart';
// import 'package:gestop/app/core/services/messages/result_message_service.dart';
// import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
// import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
// import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
// import 'package:gestop/app/features/home/presentation/controller/categoria_tipo_documento/categoria_tipo_documento_controller.dart';
// import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
// import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
// import 'package:gestop/app/features/home/presentation/widgets/forms/pessoa_documento_register_form.dart';
// import 'package:go_router/go_router.dart';
// import 'package:uikit/uikit.dart';

// class RegisterDocumentPage extends StatefulWidget {
//   const RegisterDocumentPage({super.key});

//   @override
//   State<RegisterDocumentPage> createState() => _RegisterDocumentPageState();
// }

// class _RegisterDocumentPageState extends State<RegisterDocumentPage> {
//   final userController = Injector.get<UserController>();
//   final categoriaTipoDocumentoController =
//       Injector.get<CategoriaTipoDocumentoController>();
//   final tipoDocumentoController = Injector.get<TipoDocumentoController>();
//   final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();
//   final localUploadController = Injector.get<LocalUploadController>();
//   final SelectInputController selectCategoryController =
//       SelectInputController();
//   final SelectInputController selectDocumentController =
//       SelectInputController();
//   final formKey = GlobalKey<FormState>();
//   final categoryDocumentTypeEC = TextEditingController();
//   final documentTypeEC = TextEditingController();
//   final observationEC = TextEditingController();
//   final resultMessageService = Injector.get<ResultMessageService>();

//   @override
//   void initState() {
//     super.initState();
//     clearForm();
//     categoriaTipoDocumentoController.listAllActive();
//   }

//   @override
//   void dispose() {
//     clearForm();
//     categoryDocumentTypeEC.dispose();
//     documentTypeEC.dispose();
//     observationEC.dispose();
//     super.dispose();
//   }

//   void clearForm() {
//     selectCategoryController.clear();
//     selectDocumentController.clear();
//     tipoDocumentoController.clear();
//     categoryDocumentTypeEC.clear();
//     documentTypeEC.clear();
//     observationEC.clear();
//     localUploadController.clearCache();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: RefreshIndicator(
//         onRefresh: () async {
//           clearForm();
//           await categoriaTipoDocumentoController.listAllActive();
//         },
//         child: LayoutBuilder(
//           builder: (context, constraints) => ListView(
//             physics: const AlwaysScrollableScrollPhysics(),
//             children: [
//               Column(
//                 children: [
//                   const SizedBox(height: SizeToken.md),
//                   ContentDefault(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       spacing: SizeToken.lg,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 IconButtonLargeDark(
//                                   onTap: () {
//                                     context.pop();
//                                   },
//                                   icon: IconConstant.arrowLeft,
//                                 ),
//                                 const SizedBox(width: SizeToken.sm),
//                                 TextHeadlineH2(text: TextConstant.documentData),
//                               ],
//                             ),
//                           ],
//                         ),
//                         TextLabelL3Dark(text: TextConstant.fillOutFormWithFile),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: SizeToken.sm),

//                   DividerDefault(),

//                   Padding(
//                     padding: EdgeInsetsGeometry.symmetric(
//                       horizontal: SizeToken.lg,
//                       vertical: SizeToken.md,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       spacing: SizeToken.sm,
//                       children: [
//                         Column(
//                           spacing: SizeToken.lg,
//                           children: [
//                             Observer(
//                               builder: (context) {
//                                 return PessoaDocumentoRegisterForm(
//                                   formKey: formKey,
//                                   isLoadingCategory:
//                                       categoriaTipoDocumentoController
//                                           .isLoading,
//                                   categoryDocumentTypeEC:
//                                       categoryDocumentTypeEC,
//                                   documentTypeEC: documentTypeEC,
//                                   listCategoryDocumentType:
//                                       categoriaTipoDocumentoController
//                                           .categoryDocumentTypes
//                                           ?.map((e) => e.nome)
//                                           .toList(),
//                                   observationEC: observationEC,
//                                   selectInputControllerCategoryDocumentType:
//                                       selectCategoryController,
//                                   selectInputControllerDocumentType:
//                                       selectDocumentController,
//                                 );
//                               },
//                             ),

//                             Observer(
//                               builder: (_) {
//                                 return SizedBox(
//                                   width: double.infinity,
//                                   child: ButtonSmallDark(
//                                     isLoading:
//                                         pessoaDocumentoController.isLoading,
//                                     text: TextConstant.send,
//                                     onPressed: () async {
//                                       await localUploadController.clicked();
//                                       if ((formKey.currentState?.validate() ??
//                                               false) &&
//                                           localUploadController.file != null) {
//                                         final data =
//                                             PessoaDocumentoRegisterParam(
//                                               observacao: observationEC.text,
//                                               tipoDocumento:
//                                                   documentTypeEC.text,
//                                               documento:
//                                                   localUploadController.file!,
//                                             );
//                                         try {
//                                           await pessoaDocumentoController
//                                               .registerMe(data);
//                                         } finally {
//                                           if (!pessoaDocumentoController
//                                               .isLoading) {
//                                             clearForm();
//                                           }
//                                         }
//                                       }
//                                     },
//                                   ),
//                                 );
//                               },
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: SizeToken.md),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
