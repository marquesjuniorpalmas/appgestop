import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ListTileQuickShortcutCardWidget extends StatelessWidget {
  const ListTileQuickShortcutCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: SizeToken.xs,
      children: [
        ListTileQuickShortcutsCardInfo(
          title: TextConstant.sendingDocuments,
          subtitle: TextConstant.sendingDocumentsDescription,
          leadingIcon: IconConstant.uploadFile,
          trailingIcon: IconConstant.arrowForwardIos,
          onTap: () => context.push('/document'),
        ),
        ListTileQuickShortcutsCardInfo(
          isSuccess: true,
          title: TextConstant.help,
          subtitle: TextConstant.helpDescription,
          leadingIcon: IconConstant.whatsapp,
          trailingIcon: IconConstant.arrowForwardIos,
          onTap: () async {
            const String urlOriginal =
                'https://wa.me/+5511953488526?text=Olá, Gestop!\n\nEu gostaria de tirar algumas dúvidas. Você poderia me ajudar?';
            if (Platform.isIOS) {
              final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
              await launchUrl(iosUri, mode: LaunchMode.externalApplication);
            } else {
              await launchUrlString(urlOriginal);
            }
          },
        ),
        ListTileQuickShortcutsCardInfo(
          title: TextConstant.myNotifications,
          subtitle: TextConstant.myNotificationsDescription,
          leadingIcon: IconConstant.notifications,
          trailingIcon: IconConstant.arrowForwardIos,
          onTap: () => context.push('/notification'),
        )
      ],
    );
  }
}
