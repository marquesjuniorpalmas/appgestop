// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class InputUploadMedia extends StatelessWidget {
  final void Function() onTap;
  final String labelText;
  final String hintText;
  final String subHintText;
  final String icon;
  final bool isPdf;
  final File? file;
  final String? fileUrl;
  final String? fileName;
  const InputUploadMedia({
    super.key,
    required this.onTap,
    required this.labelText,
    required this.hintText,
    required this.subHintText,
    required this.icon,
    required this.isPdf,
    this.file,
    this.fileUrl,
    this.fileName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: SizeToken.xs,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextLabelL1Dark(text: labelText),
        InkWell(
          onTap: onTap,
          child: DottedBorder(
            color: ColorToken.semiDark,
            strokeWidth: 1,
            dashPattern: const [8, 3],
            child: Container(
              height: 160,
              color: ColorToken.neutral,
              width: double.infinity,
              child: file != null
                  ? Stack(
                      children: [
                        isPdf
                            ? PdfPreview(
                                file: file,
                              )
                            : Image.file(
                                File(file!.path),
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.contain,
                              ),
                        Positioned(
                          top: -10,
                          right: -10,
                          child: IconSemiLargeSemiDark(
                            icon: icon,
                            padding: SizeToken.lg,
                          ),
                        ),
                        Positioned(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  IconSemiLargeSemiDark(
                                    icon: icon,
                                    padding: SizeToken.lg,
                                  ),
                                  TextLabelL1Dark(
                                    text: hintText,
                                  ),
                                  TextLabelL3SemiDark(
                                    text: subHintText,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : fileUrl != null
                      ? Stack(
                          children: [
                            isPdf
                                ? PdfPreview(
                                    pdfUrl: fileUrl,
                                  )
                                : Image.network(
                                    fileUrl!,
                                    height: 120,
                                    width: double.infinity,
                                    fit: BoxFit.contain,
                                  ),
                            Positioned(
                              child: Column(
                                spacing: SizeToken.sm,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  IconSemiLargeSemiDark(
                                    icon: icon,
                                    padding: SizeToken.lg,
                                  ),
                                  TextLabelL1Dark(
                                    text: hintText,
                                  ),
                                  TextLabelL3SemiDark(
                                    text: subHintText,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Stack(
                          children: [
                            Column(
                              spacing: SizeToken.sm,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                IconSemiLargeSemiDark(
                                  icon: icon,
                                  padding: SizeToken.lg,
                                ),
                                TextLabelL1Dark(
                                  text: hintText,
                                ),
                                TextLabelL3SemiDark(
                                  text: subHintText,
                                ),
                              ],
                            ),
                            Positioned(
                              top: -10,
                              right: -10,
                              child: IconSemiLargeSemiDark(
                                icon: icon,
                                padding: SizeToken.lg,
                              ),
                            ),
                          ],
                        ),
            ),
          ),
        ),
        if (file != null || fileUrl != null)
          TextLabelL3SemiDark(
            text: fileName.toString(),
          ),
      ],
    );
  }
}
