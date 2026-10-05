// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/code_value_object.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/presentation/controllers/reset_password/reset_password_controller.dart';
import 'package:gestop/app/features/auth/presentation/widgets/forms/reset_password_form_widget.dart';

class ResetPasswordPage extends StatefulWidget {
  final String? email;
  final String? code;
  final int? unit;

  const ResetPasswordPage({super.key, this.email, this.code, this.unit});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final passwordResetController = Injector.get<ResetPasswordController>();

  final emailEC = TextEditingController();
  final codeEC = TextEditingController();
  final passwordEC = TextEditingController();
  final passwordConfirmationEC = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    emailEC.text = widget.email ?? '';
    codeEC.text = widget.code ?? '';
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
                      TextHeadlineH2(text: TextConstant.updatePassword),
                      TextBodyB1SemiDark(
                        text: TextConstant.inputNewResetPassword,
                      ),
                      TextButtonIconInfo(
                        text: emailEC.text,
                        icon: IconConstant.mail,
                      ),
                      ResetPasswordFormWidget(
                        formKey: formKey,
                        passwordEC: passwordEC,
                        passwordConformationEC: passwordConfirmationEC,
                      ),

                      Observer(
                        builder: (_) {
                          return SizedBox(
                            width: double.infinity,
                            child: ButtonSmallDark(
                              isLoading: passwordResetController.isLoading,
                              text: TextConstant.send,
                              onPressed: () async {
                                if ((formKey.currentState?.validate() ??
                                        false) &&
                                    (emailEC.text.isNotEmpty &&
                                        emailEC.text != '') &&
                                    (codeEC.text.isNotEmpty &&
                                        codeEC.text != '') &&
                                    widget.unit != null) {
                                  final data = ResetPasswordParam(
                                    email: EmailValueObject(emailEC.text),
                                    code: CodeValueObject(codeEC.text),
                                    password: PasswordValueObject(
                                      passwordEC.text,
                                    ),
                                    passwordConfirmation: PasswordValueObject(
                                      passwordConfirmationEC.text,
                                    ),
                                    systemUnitId: widget.unit!,
                                  );
                                  try {
                                    await passwordResetController.resetPassword(
                                      data,
                                    );
                                  } finally {
                                    if (passwordResetController.isLoading ==
                                        false) {
                                      if (passwordResetController
                                              .isServerError ==
                                          false) {
                                        context.push('/login');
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
