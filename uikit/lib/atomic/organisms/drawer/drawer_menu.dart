// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class DrawerMenu extends StatelessWidget {
  final void Function() menuOnPressed;
  final void Function() firstOnPressed;
  final void Function() secoundOnPressed;
  final void Function() thirdOnPressed;
  final void Function() fourthOnPressed;
  final void Function() privacyPolicyOnPressed;
  final void Function() deleteAccountOnPressed;
  final void Function() logoutOnPressed;
  final String nameUser;
  final String wellcome;
  final String firstText;
  final String secoundText;
  final String thirdText;
  final String fourthText;
  final String privacyPolicyText;
  final String deleteAccountText;
  final String logoutText;
  final String firstIcon;
  final String secoundIcon;
  final String thirdIcon;
  final String fourthIcon;
  final String privacyPolicyIcon;
  final String deleteAccountIcon;
  final String logoutIcon;
  final String logo;
  final bool isLoading;
  const DrawerMenu({
    super.key,
    required this.menuOnPressed,
    required this.firstOnPressed,
    required this.secoundOnPressed,
    required this.thirdOnPressed,
    required this.fourthOnPressed,
    required this.privacyPolicyOnPressed,
    required this.deleteAccountOnPressed,
    required this.logoutOnPressed,
    required this.nameUser,
    required this.wellcome,
    required this.firstText,
    required this.secoundText,
    required this.thirdText,
    required this.fourthText,
    required this.privacyPolicyText,
    required this.deleteAccountText,
    required this.logoutText,
    required this.firstIcon,
    required this.secoundIcon,
    required this.thirdIcon,
    required this.fourthIcon,
    required this.privacyPolicyIcon,
    required this.deleteAccountIcon,
    required this.logoutIcon,
    required this.logo,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                color: ColorToken.info,
                padding: const EdgeInsets.only(
                    top: SizeToken.xl3, bottom: SizeToken.lg),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: SizeToken.lg),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: SizeToken.sm,
                        children: [
                          ProfileMenuNavDetail(
                            name: nameUser,
                            onTap: menuOnPressed,
                            isLoading: isLoading,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextHeadlineH1Light(text: logo),
                                TextLabelL2Light(
                                  text: wellcome,
                                  overflow: true,
                                  maxLines: 1,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: SizeToken.xs,
                  ),
                  Column(
                    children: [
                      MenuItem(
                        text: firstText,
                        icon: firstIcon,
                        onPressed: firstOnPressed,
                      ),
                      MenuItem(
                        text: secoundText,
                        icon: secoundIcon,
                        onPressed: secoundOnPressed,
                      ),
                      MenuItem(
                        text: thirdText,
                        icon: thirdIcon,
                        onPressed: thirdOnPressed,
                      ),
                      const SizedBox(
                        height: SizeToken.sm,
                      ),
                      const DividerDefault(),
                      MenuItem(
                        text: fourthText,
                        icon: fourthIcon,
                        onPressed: fourthOnPressed,
                      ),
                       MenuItem(
                        text: privacyPolicyText,
                        icon: privacyPolicyIcon,
                        onPressed: privacyPolicyOnPressed,
                      ),
                       const SizedBox(
                        height: SizeToken.xs,
                      ),
                       MenuItem(
                        text: deleteAccountText,
                        icon: deleteAccountIcon,
                        onPressed: deleteAccountOnPressed,
                        isDanger: true,
                        paddinIcon:  SizeToken.sm,
                                             ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: SizeToken.lg),
            child: MenuItem(
              text: logoutText,
              icon: logoutIcon,
              onPressed: logoutOnPressed,
            ),
          ),
        ],
      ),
    );
  }
}
