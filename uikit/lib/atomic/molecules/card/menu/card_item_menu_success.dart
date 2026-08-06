// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CardItemMenuSuccess extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  final String trailingIcon;
  final Widget status;
  final void Function()? onTap;

  const CardItemMenuSuccess({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    required this.trailingIcon,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: SizeToken.sm,
              children: [
                IconLargeSuccess(
                  icon: leadingIcon,
                  isNarrow: true,
                  isBackgroundColor: true,
                  padding: SizeToken.xs,
                  borderRadius: SizeToken.xs,
                  backgroundColor: ColorToken.semiSuccess,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextLabelL4Dark(
                        text: title,
                      ),
                      TextBodyB2SemiDark(
                        text: subtitle,
                      ),
                    ],
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    status,
                    IconMediumSemiDark(icon: trailingIcon, padding: SizeToken.sm,),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
