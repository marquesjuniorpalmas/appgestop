// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class ModalSheet extends StatelessWidget {
  final String? iconBack;
  final String? title;
  final Widget? description;
  final String? iconCancel;
  final String? cancelText;
  final String? continueText;
  final String? iconBannerLeft;
  final String? iconBannerRigth;
  final bool progressIsDark;
  final bool isLoading;
  final void Function()? continueOnTap;
  final void Function()? cancelOnTap;

  const ModalSheet({
    super.key,
    this.iconBack,
    this.title,
    this.description,
    this.iconCancel,
    this.cancelText,
    this.continueText,
    this.iconBannerLeft,
    this.iconBannerRigth,
    this.progressIsDark = false,
    this.isLoading = false,
    this.continueOnTap,
    this.cancelOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: SizeToken.md, vertical: SizeToken.lg),
        child: Wrap(
          children: [
            Row(
              children: [
                if (iconBack != null)
                  IconButtonLargeDark(
                      onTap: () => context.pop(), icon: iconBack.toString()),
                const SizedBox(
                  width: SizeToken.md,
                ),
                if (title != null)
                  Flexible(
                      child: TextLabelL1Dark(
                    text: title.toString(),
                  ))
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (description != null)
                  Padding(
                      padding: const EdgeInsets.only(
                          top: SizeToken.md,
                          bottom: SizeToken.lg,
                          left: SizeToken.md,
                          right: SizeToken.md),
                      child: description),
              ],
            ),
            if (iconBannerLeft != null && iconBannerRigth != null)
              Row(
                children: [
                  Expanded(
                    child: ButtonBanner(
                      text: cancelText.toString(),
                      icon: iconBannerLeft.toString(),
                      onPressed: cancelOnTap,
                    ),
                  ),
                  const SizedBox(
                    width: SizeToken.md,
                  ),
                  Expanded(
                    child: ButtonBanner(
                      text: continueText.toString(),
                      icon: iconBannerRigth.toString(),
                      onPressed: continueOnTap,
                    ),
                  ),
                ],
              ),
            if (iconBannerLeft == null && iconBannerRigth == null)
              Row(
                children: [
                  Expanded(
                    child: ButtonCancel(
                      icon: iconCancel,
                      text: cancelText.toString(),
                      onPressed: cancelOnTap,
                    ),
                  ),
                  const SizedBox(
                    width: SizeToken.md,
                  ),
                  Expanded(
                    child: ButtonProgress(
                      text: continueText.toString(),
                      onPressed: continueOnTap,
                      isLoading: isLoading,
                      isDark: progressIsDark,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
