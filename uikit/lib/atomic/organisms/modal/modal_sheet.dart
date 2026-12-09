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
  final String? alternativeText;
  final String? continueText;
  final String? iconBannerLeft;
  final String? iconBannerCenter;
  final String? iconBannerRigth;
  final bool progressIsDark;
  final bool cancelIsDark;
  final bool isLoading;
  final void Function()? continueOnTap;
  final void Function()? cancelOnTap;
  final void Function()? alternativeOnTap;
  final Color? backgroundColorCancelButton;
  final Color? backgroundColorProgressButton;

  const ModalSheet({
    super.key,
    this.iconBack,
    this.title,
    this.description,
    this.iconCancel,
    this.cancelText,
    this.alternativeText,
    this.continueText,
    this.iconBannerLeft,
    this.iconBannerCenter,
    this.iconBannerRigth,
    this.progressIsDark = false,
    this.cancelIsDark = false,
    this.isLoading = false,
    this.continueOnTap,
    this.cancelOnTap,
    this.alternativeOnTap,
    this.backgroundColorCancelButton,
    this.backgroundColorProgressButton,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: SizeToken.md,
            vertical: SizeToken.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  if (iconBack != null)
                    IconButtonLargeDark(
                      onTap: () => context.pop(),
                      icon: iconBack.toString(),
                    ),
                  const SizedBox(width: SizeToken.md),
                  if (title != null)
                    Flexible(
                      child: TextLabelL1Dark(
                        text: title.toString(),
                      ),
                    ),
                ],
              ),
              if (description != null)
                Flexible(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: SizeToken.md,
                        bottom: SizeToken.lg,
                        left: SizeToken.md,
                        right: SizeToken.md,
                      ),
                      child: description,
                    ),
                  ),
                ),
              if (iconBannerLeft != null &&
                  iconBannerCenter != null &&
                  iconBannerRigth != null)
                Row(
                  spacing: SizeToken.sm,
                  children: [
                    Expanded(
                      child: ButtonBanner(
                        text: cancelText.toString(),
                        icon: iconBannerLeft.toString(),
                        onPressed: cancelOnTap,
                      ),
                    ),
                    Expanded(
                      child: ButtonBanner(
                        text: alternativeText.toString(),
                        icon: iconBannerCenter.toString(),
                        onPressed: alternativeOnTap,
                      ),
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
                        isLoading: isLoading,
                        icon: iconCancel,
                        text: cancelText.toString(),
                        onPressed: isLoading ? null : cancelOnTap,
                        isDark: cancelIsDark,
                        backgroundColor: backgroundColorCancelButton,
                      ),
                    ),
                    const SizedBox(width: SizeToken.md),
                    Expanded(
                      child: ButtonProgress(
                        text: continueText.toString(),
                        onPressed: isLoading ? null : continueOnTap,
                        isLoading: isLoading,
                        isDark: progressIsDark,
                        backgroundColor: backgroundColorProgressButton,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
