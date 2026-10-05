import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/services/upgrader_version/upgrader_version_service.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/utils/platforms/platform_app.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/presentation/controllers/system_unit/system_unit_controller.dart';
import 'package:gestop/app/features/auth/presentation/widgets/forms/auth_login_form_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final authController = Injector.get<AuthController>();
  final userController = Injector.get<UserController>();

  final emailEC = TextEditingController();

  final passwordEC = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final systemUnitController = Injector.get<SystemUnitController>();

  final upgradeVersionService = Injector.get<UpgraderVersionService>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await authController.load();
    await upgradeVersionService.checkVersion();
    if (authController.isTokenValid) {
      if (userController.user == null) {
        await userController.details();
      }
      await userController.syncPlayerIdByNotification();
      context.go('/home');
    } else {
      context.go('/login');
    }
    systemUnitController.listAll();
    systemUnitController.clean();
    await upgradeVersionService.checkVersion();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    emailEC.dispose();
    passwordEC.dispose();
    systemUnitController.clean();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isApple = PlatformApp.isApplePlatform(context);
    return UpgradeAlert(
      dialogStyle: isApple
          ? UpgradeDialogStyle.cupertino
          : UpgradeDialogStyle.material,
      upgrader: upgradeVersionService.upgrader,
      child: Scaffold(
        body: RefreshIndicator(
          onRefresh: () async => await init(),
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(SizeToken.lg),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: SizeToken.lg,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: SizeToken.sm,
                      children: [
                        Image.asset(
                          ImageConstant.logoSplash,
                          height: SizeToken.xl3,
                        ),
                        TextBodyB1SemiDark(text: TextConstant.subtitleLogo),
                        TextHeadlineH2(text: TextConstant.wellcomeBack),
                        TextBodyB1SemiDark(
                          text: TextConstant.accessYourAccount,
                        ),
                        SizedBox(height: SizeToken.xs),
                        AuthLoginFormWidget(
                          formKey: formKey,
                          emailEC: emailEC,
                          passwordEC: passwordEC,
                        ),
                        LinkSeeMore(
                          beforeText: TextConstant.resetPasswordHere,
                          text: TextConstant.clickHere,
                          onTap: () => context.push('/forgot-password'),
                        ),
                        Column(
                          spacing: SizeToken.xxs,
                          children: [
                            Observer(
                              builder: (_) {
                                return SizedBox(
                                  width: double.infinity,
                                  child: ButtonSmallDark(
                                    isLoading:
                                        (authController.isLoading ||
                                        userController.isLoading),
                                    text: TextConstant.loggin,
                                    onPressed: () async {
                                      String? so;
                                      if (Platform.isIOS) {
                                        so = 'iOS';
                                      } else {
                                        so = 'Android';
                                      }
                                      final selectedUnitId =
                                          systemUnitController.systemUnit;

                                      if ((formKey.currentState?.validate() ??
                                              false) &&
                                          selectedUnitId != null) {
                                        final data = AuthLoginParam(
                                          email: EmailValueObject(emailEC.text),
                                          password: passwordEC.text,
                                          systemUnitId: selectedUnitId.id,
                                          so: so,
                                        );

                                        try {
                                          await authController.login(data);
                                        } finally {
                                          if (userController.user == null) {
                                            await userController.details();
                                          }
                                          if (authController.isLoading ==
                                              false) {
                                            if (authController.isTokenValid) {
                                              await userController
                                                  .syncPlayerIdByNotification();
                                              context.go('/home');
                                            }
                                          }
                                        }
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                            SizedBox(
                              width: double.infinity,
                              child: ButtonSmallInfo(
                                text:
                                    "${TextConstant.dontHaveAccount}${TextConstant.clickHere}",
                                onPressed: () => context.push('/register'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        floatingActionButton: MediaQuery.of(context).viewInsets.bottom > 0
            ? null
            : FloatingActionButton.extended(
                onPressed: () async {
                  const String urlOriginal =
                      'https://wa.me/+5511953488526?text=Olá, Gestop!\n\nEu gostaria de tirar algumas dúvidas. Você poderia me ajudar?';
                  if (Platform.isIOS) {
                    final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
                    await launchUrl(
                      iosUri,
                      mode: LaunchMode.externalApplication,
                    );
                  } else {
                    await launchUrlString(urlOriginal);
                  }
                },
                elevation: 0.1,
                focusElevation: 0.1,
                hoverElevation: 0,
                highlightElevation: 0,
                disabledElevation: 0,
                extendedIconLabelSpacing: 2,
                backgroundColor: ColorToken.neutral,
                label: TextLabelL6Info(text: TextConstant.suport),
                icon: IconMediumSuccess(
                  isBackgroundColor: false,
                  icon: IconConstant.whatsapp,
                  padding: SizeToken.xxs,
                ),
              ),
      ),
    );
  }
}
