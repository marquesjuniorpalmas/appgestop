import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';
import 'package:gestop/app/features/auth/presentation/widgets/forms/user_login_form_widget.dart';
import 'package:uikit/uikit.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final authController = Injector.get<AuthController>();

  final emailEC = TextEditingController();

  final passwordEC = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailEC.dispose();
    passwordEC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          await authController.load();
          if (authController.isTokenValid) {
            debugPrint('Token Válido: ${authController.userViewmodel.token}');
          }
        },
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
                      TextBodyB1SemiDark(text: TextConstant.accessYourAccount),
                      SizedBox(height: SizeToken.xs),
                      UserLoginFormWidget(
                        formKey: formKey,
                        emailEC: emailEC,
                        passwordEC: passwordEC,
                      ),
                      SizedBox(height: SizeToken.xxs),
                      Observer(
                        builder: (_) {
                          return SizedBox(
                            width: double.infinity,
                            child: ButtonSmallDark(
                              isLoading: authController.isLoading,
                              text: TextConstant.loggin,
                              onPressed: () async {
                                if (formKey.currentState?.validate() ?? false) {
                                  final data = UserLoginParam(
                                    email: EmailValueObject(emailEC.text),
                                    password: passwordEC.text,
                                  );
                                  try {
                                    await authController.login(data);
                                  } finally {
                                    if (authController.isLoading == false) {
                                      await authController.load();
                                      if (authController.isTokenValid) {
                                        debugPrint(
                                          'Token Válido: ${authController.userViewmodel.token}',
                                        );
                                      }
                                    }
                                  }
                                }
                              },
                            ),
                          );
                        },
                      ),
                      SizedBox(height: SizeToken.xxs),
                      LinkSeeMore(
                        text: TextConstant.forgetPassword,
                        onTap: () {},
                      ),
                    ],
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
