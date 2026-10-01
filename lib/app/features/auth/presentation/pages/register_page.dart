// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/core/value_objects/phone_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/presentation/controllers/system_unit/system_unit_controller.dart';
import 'package:gestop/app/features/auth/presentation/widgets/forms/auth_register_form_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final authController = Injector.get<AuthController>();
  final nameEC = TextEditingController();
  final surnameEC = TextEditingController();
  final emailEC = TextEditingController();
  final phoneEC = TextEditingController();
  final passwordEC = TextEditingController();
  final passwordConfirmationEC = TextEditingController();
  final systemUnitIdEC = TextEditingController();

  String internationalPhone = '';

  final formKey = GlobalKey<FormState>();
  final systemUnitController = Injector.get<SystemUnitController>();

  @override
  void initState() {
    super.initState();
    systemUnitController.listAll();
    systemUnitController.clean();
  }

  @override
  void dispose() {
    nameEC.dispose();
    surnameEC.dispose();
    emailEC.dispose();
    phoneEC.dispose();
    passwordEC.dispose();
    passwordConfirmationEC.dispose();
    internationalPhone = '';
    systemUnitController.clean();
    super.dispose();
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
                      TextHeadlineH2(text: TextConstant.registerAccount),
                      TextBodyB1SemiDark(
                        text: TextConstant.inputRegisterAccount,
                      ),
                      SizedBox(height: SizeToken.xs),
                      Padding(
                        padding: const EdgeInsets.only(bottom: SizeToken.xs),
                        child: AuthRegisterFormWidget(
                          formKey: formKey,
                          nameEC: nameEC,
                          surnameEC: surnameEC,
                          emailEC: emailEC,
                          phoneEC: phoneEC,
                          passwordEC: passwordEC,
                          passwordConformationEC: passwordConfirmationEC,
                          onPhoneChanged: (phone) {
                            internationalPhone = phone;
                          },
                        ),
                      ),
                      Observer(
                        builder: (_) {
                          return SizedBox(
                            width: double.infinity,
                            child: ButtonSmallDark(
                              isLoading: authController.isLoading,
                              text: TextConstant.registerMe,
                              onPressed: () async {
                                final selectedUnitId =
                                    systemUnitController.systemUnit?.id;

                                if ((formKey.currentState?.validate() ??
                                        false) &&
                                    selectedUnitId != null) {
                                  final data = AuthRegisterParam(
                                    name: nameEC.text,
                                    surname: surnameEC.text,
                                    email: EmailValueObject(emailEC.text),
                                    telemovel:
                                        internationalPhone.trim().isNotEmpty
                                        ? PhoneValueObject(internationalPhone)
                                        : null,
                                    password: PasswordValueObject(
                                      passwordEC.text,
                                    ),
                                    systemUnitId: selectedUnitId,
                                  );
                                  try {
                                    await authController.register(data);
                                  } finally {
                                    if (authController.isLoading == false) {
                                      if (authController.isServerError ==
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
                        beforeText: TextConstant.haveAccount,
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
              icon: IconMediumInfo(
                isBackgroundColor: false,
                icon: IconConstant.help,
                padding: SizeToken.xxs,
              ),
            ),
    );
  }
}
