// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class DrawerMenu extends StatefulWidget {
  final void Function() menuOnPressed;
  final void Function() firstOnPressed;
  final void Function() secoundOnPressed;
  final void Function() thirdOnPressed;
  final void Function() fourthOnPressed;
  final void Function() fifthOnPressed;
  final void Function() sixthOnPressed;
  final void Function() shareAppOnPressed;
  final void Function() privacyPolicyOnPressed;
  final void Function() deleteAccountOnPressed;
  final void Function() logoutOnPressed;
  final String nameUser;
  final String wellcome;
  final String firstText;
  final String secoundText;
  final String thirdText;
  final String fourthText;
  final String fifthText;
  final String sixthText;
  final String privacyPolicyText;
  final String deleteAccountText;
  final String logoutText;
  final String shareText;
  final String firstIcon;
  final String secoundIcon;
  final String thirdIcon;
  final String fourthIcon;
  final String fifthIcon;
  final String sixthIcon;
  final String privacyPolicyIcon;
  final String deleteAccountIcon;
  final String logoutIcon;
  final String shareIcon;
  final String logo;
  final bool isLoading;

  const DrawerMenu({
    super.key,
    required this.menuOnPressed,
    required this.firstOnPressed,
    required this.secoundOnPressed,
    required this.thirdOnPressed,
    required this.fourthOnPressed,
    required this.fifthOnPressed,
    required this.shareAppOnPressed,
    required this.privacyPolicyOnPressed,
    required this.deleteAccountOnPressed,
    required this.logoutOnPressed,
    required this.nameUser,
    required this.wellcome,
    required this.firstText,
    required this.secoundText,
    required this.thirdText,
    required this.fourthText,
    required this.fifthText,
    required this.privacyPolicyText,
    required this.deleteAccountText,
    required this.logoutText,
    required this.shareText,
    required this.firstIcon,
    required this.secoundIcon,
    required this.thirdIcon,
    required this.fourthIcon,
    required this.fifthIcon,
    required this.privacyPolicyIcon,
    required this.deleteAccountIcon,
    required this.logoutIcon,
    required this.shareIcon,
    required this.logo,
    this.isLoading = false,
    required this.sixthOnPressed,
    required this.sixthText,
    required this.sixthIcon,
  });

  @override
  State<DrawerMenu> createState() => _DrawerMenuState();
}

class _DrawerMenuState extends State<DrawerMenu> {
  final _controller = ScrollController();

  bool hasScroll = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      setState(() {
        hasScroll = _controller.position.maxScrollExtent > 0;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          controller: _controller,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            child: IntrinsicHeight(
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
                          padding: const EdgeInsets.symmetric(
                              horizontal: SizeToken.lg),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                spacing: SizeToken.sm,
                                children: [
                                  ProfileMenuNavDetail(
                                    name: widget.nameUser,
                                    onTap: widget.menuOnPressed,
                                    isLoading: widget.isLoading,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextHeadlineH1Light(text: widget.logo),
                                        TextLabelL2Light(
                                          text: widget.wellcome,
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
                                text: widget.firstText,
                                icon: widget.firstIcon,
                                onPressed: widget.firstOnPressed,
                              ),
                              MenuItem(
                                text: widget.secoundText,
                                icon: widget.secoundIcon,
                                onPressed: widget.secoundOnPressed,
                              ),
                              MenuItem(
                                text: widget.thirdText,
                                icon: widget.thirdIcon,
                                onPressed: widget.thirdOnPressed,
                              ),
                              MenuItem(
                                text: widget.fifthText,
                                icon: widget.fifthIcon,
                                onPressed: widget.fifthOnPressed,
                              ),
                              MenuItem(
                                text: widget.sixthText,
                                icon: widget.sixthIcon,
                                onPressed: widget.sixthOnPressed,
                              ),
                              const SizedBox(
                                height: SizeToken.sm,
                              ),
                              const DividerDefault(),
                              MenuItem(
                                isSuccess: true,
                                text: widget.fourthText,
                                icon: widget.fourthIcon,
                                onPressed: widget.fourthOnPressed,
                              ),
                              MenuItem(
                                text: widget.privacyPolicyText,
                                icon: widget.privacyPolicyIcon,
                                onPressed: widget.privacyPolicyOnPressed,
                              ),
                              MenuItem(
                                text: widget.shareText,
                                icon: widget.shareIcon,
                                onPressed: widget.shareAppOnPressed,
                              ),
                              const SizedBox(
                                height: SizeToken.xs,
                              ),
                              MenuItem(
                                text: widget.deleteAccountText,
                                icon: widget.deleteAccountIcon,
                                onPressed: widget.deleteAccountOnPressed,
                                isDanger: true,
                                paddinIcon: SizeToken.xxs,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (hasScroll)
                    const Padding(
                      padding: EdgeInsets.only(top: SizeToken.lg),
                      child: DividerDefault(),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: SizeToken.lg),
                    child: MenuItem(
                      text: widget.logoutText,
                      icon: widget.logoutIcon,
                      onPressed: widget.logoutOnPressed,
                    ),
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
