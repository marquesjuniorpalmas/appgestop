import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/presentation/controllers/reset_password/reset_password_controller.dart';
import 'package:gestop/app/features/auth/presentation/controllers/system_unit/system_unit_controller.dart';
import 'package:gestop/app/features/auth/presentation/widgets/forms/forgot_password_form_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final passwordResetController = Injector.get<ResetPasswordController>();

  final emailEC = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final systemUnitController = Injector.get<SystemUnitController>();

  @override
  void initState() {
    super.initState();
    passwordResetController.loadTime();
    systemUnitController.listAll();
    systemUnitController.clean();
  }

  @override
  void dispose() {
    super.dispose();
    systemUnitController.clean();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => {},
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
                      TextHeadlineH2(text: TextConstant.recoveringAccess),
                      TextBodyB1SemiDark(
                        text: TextConstant.inputYourEmailForgotPassword,
                      ),
                      SizedBox(height: SizeToken.xs),
                      ForgotPasswordFormWidget(
                        formKey: formKey,
                        emailEC: emailEC,
                      ),

                      Observer(
                        builder: (_) {
                          return SizedBox(
                            width: double.infinity,
                            child: ButtonSmallDark(
                              isActive: passwordResetController.canResend,
                              isLoading: passwordResetController.isLoading,
                              text: passwordResetController.canResend
                                  ? TextConstant.send
                                  : TextConstant.waitTime(
                                      passwordResetController.time.toString(),
                                    ),
                              onPressed: () async {
                                final selectedUnitId =
                                    systemUnitController.systemUnit;
                                if ((formKey.currentState?.validate() ??
                                        false) &&
                                    selectedUnitId != null) {
                                  final data = ForgotPasswordParam(
                                    email: EmailValueObject(emailEC.text),
                                    systemUnitId: selectedUnitId.id,
                                  );
                                  try {
                                    await passwordResetController
                                        .forgotPassword(data);
                                  } finally {
                                    if (passwordResetController.isLoading ==
                                        false) {
                                      if (passwordResetController
                                              .isServerError ==
                                          false) {
                                        context.push(
                                          '/verify-opt',
                                          extra: {
                                            'email': emailEC.text,
                                            'unit': selectedUnitId.id,
                                          },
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
                        beforeText: TextConstant.goBackLoginScreen,
                        text: TextConstant.clickHere,
                        onTap: () => context.push('/login'),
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
                  await launchUrl(iosUri, mode: LaunchMode.externalApplication);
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
    );
  }
}
