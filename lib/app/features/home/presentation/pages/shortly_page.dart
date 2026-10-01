import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ShortlyPage extends StatelessWidget {
  const ShortlyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => () {},
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: ContentDefault(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: SizeToken.xl3),
                      child: Row(
                        children: [
                          IconButtonLargeDark(
                            onTap: () {
                              context.go('/home');
                            },
                            icon: IconConstant.arrowLeft,
                          ),
                          const SizedBox(width: SizeToken.sm),
                          TextHeadlineH2(text: TextConstant.shortly),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: SizeToken.md),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconLargeWarning(
                            icon: IconConstant.schedule,
                            isBackgroundColor: true,
                            backgroundColor: ColorToken.semiWarning,
                          ),
                          const SizedBox(height: SizeToken.md),
                          TextLabelL1Dark(
                            text: "${TextConstant.shortly}!",
                          ),
                          const SizedBox(height: SizeToken.sm),
                          TextBodyB1SemiDark(
                            text: TextConstant.shortlyMessage,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: SizeToken.lg),
                          ButtonSmallDark(
                            text:
                                '${TextConstant.helpHere}${TextConstant.clickHere}',
                            onPressed: () async {
                              const String urlOriginal =
                                  'https://wa.me/+5511953488526?text=Olá, Gestop!\n\nEu gostaria de tirar algumas dúvidas. Você poderia me ajudar?';
                              if (Platform.isIOS) {
                                final Uri iosUri = Uri.parse(
                                  Uri.encodeFull(urlOriginal),
                                );
                                await launchUrl(
                                  iosUri,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                await launchUrlString(urlOriginal);
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}