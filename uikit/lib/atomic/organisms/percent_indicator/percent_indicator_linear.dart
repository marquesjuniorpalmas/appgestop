// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:uikit/atomic/molecules/molecule.dart';
import 'package:uikit/tokens/token.dart';

class PercentIndicatorLinear extends StatelessWidget {
  final double percent;
  final String title;
  final String legend;

  const PercentIndicatorLinear({
    super.key,
    required this.percent,
    required this.title,
    required this.legend,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: SizeToken.xs,
      children: [
        TextLabelL4Dark(text: title),
        Row(
          spacing: SizeToken.sm,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: LinearPercentIndicator(
                animation: true,
                padding: EdgeInsets.zero,
                animationDuration: 1000,
                lineHeight: SizeToken.sm,
                percent: percent,
                progressColor: ColorToken.success,
                backgroundColor: ColorToken.neutral,
                barRadius: const Radius.circular(SizeToken.sm),
              ),
            ),
            TextHeadlineH2Success(text: "${(percent*100).toInt()}%")
          ],
        ),
        TextBodyB2SemiDark(text: legend)
      ],
    );
  }
}
