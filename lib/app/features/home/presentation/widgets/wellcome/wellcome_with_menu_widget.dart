import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/utils/extensions/extension_text.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class WellcomeWithMenuWidget extends StatelessWidget {
  WellcomeWithMenuWidget({super.key});
  final userController = Injector.get<UserController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Observer(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: SizeToken.lg),
              child: TextHeadlineH1Dark(
                textAlign: TextAlign.center,
                text: userController.isLoading
                    ? TextConstant.loading
                    : userController.user?.name != null
                    ? TextConstant.wellcomeUser(
                        userController.user!.name.split(' ').first.capitalize(),
                      )
                    : TextConstant.goLoging,
              ),
            );
          },
        ),
        SizedBox(height: SizeToken.md),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 300),
          child: TextLabelL3SemiDark(
            text: TextConstant.subtitleWellcome,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: SizeToken.sm),
          child: DividerDefault(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: SizeToken.lg),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: SizeToken.xs,
            runSpacing: SizeToken.xs,
            children: [
              ButtonTextInfo(
                icon: IconConstant.editDocument,
                text: TextConstant.sendDocuments,
                onPressed: () => context.push('/document'),
              ),
              ButtonTextInfo(
                icon: IconConstant.help,
                text: TextConstant.help,
                onPressed: ()async {
                  const String urlOriginal = 'https://wa.me/+351917086042?text=Olá, Gestop!\n\nEu gostaria de tirar algumas dúvidas. Você poderia me ajudar?';
                  if (Platform.isIOS) {
                    final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
                    await launchUrl(iosUri, mode: LaunchMode.externalApplication);
                  } else {
                    await launchUrlString(urlOriginal);
                  }
                }
              ),
              ButtonTextInfo(
                icon: IconConstant.notifications,
                text: TextConstant.myNotification,
                onPressed: () => context.push('/notification'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
