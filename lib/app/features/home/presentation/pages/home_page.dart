import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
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

  @override
  void initState() {
    super.initState();
    userController.details();
    init();
  }

  Future<void> init() async {
    await authController.load();
    if (authController.isTokenValid) {
      await userController.details();
      context.go('/home');
    } else {
      await authController.logout();
      context.go('/login');
    }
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
                    child: Observer(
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
                              text: "Nome: ${userController.user?.nome}",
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
                                  "Cadastrado em: ${userController.user?.dtCadastro}",
                            ),
                            TextBodyB1Dark(
                              text: "Token ${authController.isTokenValid}",
                            ),
                          ],
                        );
                      },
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
