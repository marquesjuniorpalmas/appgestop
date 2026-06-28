// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/value_objects/code_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';
import 'package:gestop/app/features/auth/presentation/widgets/forms/verify_opt_form_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/presentation/controllers/reset_password/reset_password_controller.dart';

class VerifyOtpPage extends StatefulWidget {
  final String? email;

  const VerifyOtpPage({super.key, this.email});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  final passwordResetController = Injector.get<ResetPasswordController>();

  final emailEC = TextEditingController();
  final codeEC = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    emailEC.text = widget.email ?? '';
    passwordResetController.loadTime();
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
                      TextHeadlineH2(text: TextConstant.inputingCode),
                      TextBodyB1SemiDark(text: TextConstant.inputCodeEmail),
                      TextButtonIconInfo(
                        text: emailEC.text,
                        icon: IconConstant.mail,
                      ),
                      VerifyOptFormWidget(formKey: formKey, codeEC: codeEC),
                      SizedBox(height: SizeToken.xxs),
                      Observer(
                        builder: (_) {
                          return SizedBox(
                            width: double.infinity,
                            child: ButtonSmallDark(
                              isLoading: passwordResetController.isLoading,
                              text: TextConstant.verify,
                              onPressed: () async {
                                if ((formKey.currentState?.validate() ??
                                        false) &&
                                    (emailEC.text.isNotEmpty &&
                                        emailEC.text != '')) {
                                  final data = VerifyEmailParam(
                                    email: EmailValueObject(emailEC.text),
                                    code: CodeValueObject(codeEC.text),
                                  );
                                  try {
                                    await passwordResetController.verifyOtp(
                                      data,
                                    );
                                  } finally {
                                    if (passwordResetController.isLoading ==
                                        false) {
                                      if (passwordResetController
                                              .isServerError ==
                                          false) {
                                        context.go(
                                          '/reset-password',
                                          extra: {
                                            'email': emailEC.text,
                                            'code': codeEC.text,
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
                      Observer(
                        builder: (_) {
                          if (!passwordResetController.canResend) {
                            return TextButtonIconSemiDark(
                              text: TextConstant.waitTime(
                                passwordResetController.time.toString(),
                              ),
                              icon: IconConstant.timer,
                            );
                          }
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: SizeToken.sm,
                            ),
                            child: LinkSeeMore(
                              text: TextConstant.resendCode,
                              beforeText: TextConstant.notReceiveCode,
                              onTap: () async {
                                final param = ForgotPasswordParam(
                                  email: EmailValueObject(emailEC.text),
                                );
                                await passwordResetController.forgotPassword(
                                  param,
                                );
                              },
                            ),
                          );
                        },
                      ),
                      LinkSeeMore(
                        beforeText: TextConstant.goBackRestuareAccess,
                        text: TextConstant.clickHere,
                        onTap: () => context.go('/forgot-password'),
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
