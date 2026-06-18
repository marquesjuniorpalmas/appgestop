// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:uikit/uikit.dart';

class InputUploadMedia extends StatelessWidget {
  final void Function() onTap;
  final void Function() onTapClose;
  final String labelText;
  final String hintText;
  final String subHintText;
  final String iconImageUpload;
  final String iconClose;
  final bool isPdf;
  final File? file;
  final String? fileUrl;
  final String? fileName;
  final String nameSelectFile;
  const InputUploadMedia({
    super.key,
    required this.onTap,
    required this.labelText,
    required this.hintText,
    required this.subHintText,
    required this.iconImageUpload,
    required this.iconClose,
    required this.isPdf,
    this.file,
    this.fileUrl,
    this.fileName,
    required this.onTapClose,
    required this.nameSelectFile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: SizeToken.sm,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextLabelL1Dark(text: labelText),
        InkWell(
          onTap: onTap,
          child: DottedBorder(
            color: ColorToken.dark.withValues(alpha: 0.25),
            strokeWidth: 1,
            borderType: BorderType.RRect,
            radius: const Radius.circular(SizeToken.md),
            dashPattern: const [8, 3],
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                color: ColorToken.neutral,
                borderRadius: BorderRadius.circular(SizeToken.md),
              ),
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
                                height: 160,
                                width: double.infinity,
                                fit: BoxFit.contain,
                              ),
                        Positioned(
                          top: -10,
                          right: -10,
                          child: Padding(
                            padding: const EdgeInsets.all(SizeToken.md),
                            child: IconButtonMediumInfo(
                              onTap: onTapClose,
                              icon: iconClose,
                              isBackgroundColor: true,
                            ),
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
                                    height: 160,
                                    width: double.infinity,
                                    fit: BoxFit.contain,
                                  ),
                            Positioned(
                              top: -10,
                              right: -10,
                              child: Padding(
                                padding: const EdgeInsets.all(SizeToken.md),
                                child: IconButtonMediumInfo(
                                  onTap: onTapClose,
                                  icon: iconClose,
                                  isBackgroundColor: true,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          spacing: SizeToken.sm,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(bottom: SizeToken.xxs),
                              child: SvgPicture.asset(
                                iconImageUpload,
                                height: SizeToken.xl3,
                              ),
                            ),
                            TextLabelL2Dark(
                              text: hintText,
                            ),
                            TextLabelL6SemiDark(
                              text: subHintText,
                              color: ColorToken.info,
                            ),
                          ],
                        ),
            ),
          ),
        ),
        if (file != null || fileUrl != null)
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: nameSelectFile,
                  style: Style.l6(color: ColorToken.semiDark),
                ),
                TextSpan(
                  text: fileName.toString(),
                  style: Style.l6(color: ColorToken.info),
                ),
              ],
            ),
          )
      ],
    );
  }
}
