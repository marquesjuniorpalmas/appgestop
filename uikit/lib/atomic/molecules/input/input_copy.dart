// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../../../uikit.dart';

class InputCopy extends StatelessWidget {
  final String hintText;
  final String? sufixIcon;
  final int? maxLines;
  final void Function()? sufixOnTap;
  const InputCopy({
    super.key,
    required this.hintText,
    this.sufixIcon,
    this.maxLines,
    this.sufixOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputDefault(
          borderRadius: SizeToken.sm,
          onTap: sufixOnTap,
          sufixOnTap: sufixOnTap,
          sufixIcon: sufixIcon,
          hintText: hintText,
          isTextActive: true,
          maxLines: maxLines ?? 1,
        ),
      ],
    );
  }
}
