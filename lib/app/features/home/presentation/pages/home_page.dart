import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/notificacao/notificacao_controller.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/forms/pessoa_documento_register_form.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final authController = Injector.get<AuthController>();
  final userController = Injector.get<UserController>();
  final notificacaoController = Injector.get<NotificacaoController>();

  final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();
  final localUploadController = Injector.get<LocalUploadController>();
  final formKey = GlobalKey<FormState>();
  final documentTypeEC = TextEditingController();
  final observationEC = TextEditingController();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await authController.load();
    if (authController.isTokenValid) {
      await userController.details();
      await notificacaoController.listMe();
    } else {
      await authController.logout();
      context.go('/login');
    }
  }

  @override
  void dispose() {
    documentTypeEC.dispose();
    observationEC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: ColorToken.light,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SizeToken.xxl - 3.5,
            SizeToken.sm,
            SizeToken.xxl,
            0,
          ),
          child: AppBar(
            title: Image.asset(ImageConstant.logoSplash, height: SizeToken.xl),
            actions: [
              Row(
                spacing: SizeToken.sm,
                children: [
                  Observer(
                    builder: (context) {
                      return IconButtonLargeDark(
                        number: notificacaoController.lengthNotChecked,
                        onTap: () {
                          context.go('/notification');
                        },
                        icon: IconConstant.notifications,
                      );
                    },
                  ),
                  IconButtonLargeDark(
                    onTap: () async {
                      await authController.load();
                      if (authController.isTokenValid) {
                        await authController.logout();
                      }
                      context.go('/login');
                    },
                    icon: IconConstant.logout,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => await init(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: LayoutBuilder(
            builder: (context, constraints) => Padding(
              padding: EdgeInsets.only(top: kToolbarHeight + SizeToken.xxl),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: SizeToken.xxl,
                      bottom: SizeToken.lg,
                      left: SizeToken.xxl,
                      right: SizeToken.xxl,
                    ),
                    child: InputSearch(
                      hintText: TextConstant.search,
                      prefixIcon: IconConstant.search,
                      hasShadowInput: true,
                    ),
                  ),
                  DividerDefault(),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: SizeToken.md,
                      vertical: SizeToken.lg,
                    ),
                    child: Column(
                      spacing: SizeToken.sm,
                      children: [
                        Column(
                          spacing: SizeToken.xs,
                          children: [
                            TextHeadlineH2(text: TextConstant.documentData),
                            TextLabelL3SemiDark(
                              text: TextConstant.fillOutFormWithFile,
                            ),
                            PessoaDocumentoRegisterForm(
                              formKey: formKey,
                              documentTypeEC: documentTypeEC,
                              observationEC: observationEC,
                            ),
                            Observer(
                              builder: (_) {
                                return SizedBox(
                                  width: double.infinity,
                                  child: ButtonSmallDark(
                                    isLoading: userController.isLoading,
                                    text: TextConstant.loggin,
                                    onPressed: () async {
                                      if ((formKey.currentState?.validate() ??
                                              false) &&
                                          localUploadController.file != null) {
                                        final data =
                                            PessoaDocumentoRegisterParam(
                                              observacao: observationEC.text,
                                              tipoDocumento:
                                                  documentTypeEC.text,
                                              documento:
                                                  localUploadController.file!,
                                            );
                                        try {
                                          await pessoaDocumentoController
                                              .registerMe(data);
                                        } finally {
                                          if (authController.isLoading ==
                                              false) {
                                            await init();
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

                        Observer(
                          builder: (_) {
                            if (userController.isLoading) {
                              return Center(child: CircularProgressIndicator());
                            }
                            return Column(
                              spacing: SizeToken.xxs,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextBodyB1Dark(
                                  text: "Nome: ${userController.user?.name}",
                                ),
                                TextBodyB1Dark(
                                  text: "E-mail: ${userController.user?.email}",
                                ),
                                TextBodyB1Dark(
                                  text:
                                      "Player ID: ${userController.user?.playerId}",
                                ),
                                TextBodyB1Dark(
                                  text:
                                      "Cadastrado em: ${userController.user?.createdAt}",
                                ),
                                TextBodyB1Dark(
                                  text: "Token ${authController.isTokenValid}",
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
