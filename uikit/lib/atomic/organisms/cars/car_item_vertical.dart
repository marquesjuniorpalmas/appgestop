// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CarItemVertical extends StatelessWidget {
  final Widget image;
  final String title;
  final String? labelTop;
  final Widget labelBottom;
  final String? subtitle;
  final String price;
  final String? iconLabelTop;
  final bool hasFixedWidth;
  final void Function()? onTap;

  const CarItemVertical({
    super.key,
    required this.image,
    required this.title,
    this.labelTop,
    required this.labelBottom,
    this.subtitle,
    required this.price,
    this.iconLabelTop,
    this.hasFixedWidth = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return InkWell(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.zero,
        bottomRight: Radius.zero,
        topLeft: Radius.circular(SizeToken.sm),
        topRight: Radius.circular(SizeToken.sm),
      ),
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: 
              size.width < 375
                  ? hasFixedWidth
                      ? 175
                      : (size.width - SizeToken.lg)
                  : 175,
        ),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.zero,
            bottomRight: Radius.zero,
            topLeft: Radius.circular(SizeToken.sm),
            topRight: Radius.circular(SizeToken.sm),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(SizeToken.sm),
                  child: Container(
                    color: ColorToken.neutral,
                    height: 203,
                    width: double.infinity,
                    child: image,
                  ),
                ),
                labelTop != null
                    ? Positioned(
                        top: SizeToken.xs,
                        right: SizeToken.xs,
                        child: LabelTextDanger(
                          text: labelTop!,
                          isDark: true,
                          icon: iconLabelTop,
                        ))
                    : const SizedBox.shrink()
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(SizeToken.xxs),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: SizeToken.xs),
                    child: TextLabelL5Dark(
                      text: title,
                      maxLines: 2,
                      overflow: true,
                    ),
                  ),
                  subtitle != null
                      ? Padding(
                          padding:
                              const EdgeInsetsGeometry.only(top: SizeToken.xxs),
                          child: TextLabelL6SemiDark(
                            text: subtitle!,
                            maxLines: 1,
                            overflow: true,
                          ),
                        )
                      : const SizedBox.shrink(),
                  const SizedBox(
                    height: SizeToken.xs,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      labelBottom,
                      TextLabelL4Dark(
                        text: price,
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
