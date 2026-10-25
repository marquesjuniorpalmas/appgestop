import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:uikit/uikit.dart';

class LabelGroupStatusIconTextWidget extends StatelessWidget {
  const LabelGroupStatusIconTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentDefault(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 64,
            child: Column(
              spacing: SizeToken.xs,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                LabelIcon(
                  backgroundColor: ColorToken.semiSuccess,
                  icon: IconLargeSuccess(
                    icon: IconConstant.success,
                    padding: 0,
                  ),
                ),
                TextBodyB2Dark(
                  text: TextConstant.validDocument,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(
            width: 64,
            child: Column(
              spacing: SizeToken.xs,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                LabelIcon(
                  backgroundColor: ColorToken.semiWarning,
                  icon: IconLargeWarning(
                    icon: IconConstant.schedule,
                    padding: 0,
                  ),
                ),
                TextBodyB2Dark(
                  text: TextConstant.documentUnderReview,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(
            width: 64,
            child: Column(
              spacing: SizeToken.xs,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                LabelIcon(
                  backgroundColor: ColorToken.semiDanger,
                  icon: IconLargeDanger(icon: IconConstant.error, padding: 0),
                ),
                TextBodyB2Dark(
                  text: TextConstant.missingDocument,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(
            width: 64,
            child: Column(
              spacing: SizeToken.xs,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                LabelIcon(
                  backgroundColor: ColorToken.semiPrimary,
                  icon: IconLargePrimary(
                    icon: IconConstant.directorySync,
                    padding: 0,
                  ),
                ),
                TextBodyB2Dark(
                  text: TextConstant.needsUpdating,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          SizedBox(
            width: 64,
            child: Column(
              spacing: SizeToken.xs,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                LabelIcon(
                  backgroundColor: ColorToken.neutral,
                  icon: IconLargeDark(
                    icon: IconConstant.model,
                    padding: 0,
                  ),
                ),
                TextBodyB2Dark(
                  text: TextConstant.opcionalSend,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
