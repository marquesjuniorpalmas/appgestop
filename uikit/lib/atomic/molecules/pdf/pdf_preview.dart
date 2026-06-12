// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class PdfPreview extends StatelessWidget {
  final File? file;
  final String? pdfUrl;
  const PdfPreview({
    super.key,
    this.file,
    this.pdfUrl,
  });

  @override
  Widget build(BuildContext context) {
    return PdfViewPinch(
      controller: file != null
          ? PdfControllerPinch(
              document: PdfDocument.openFile(file!.path),
            )
          : PdfControllerPinch(
              document: PdfDocument.openData(
                Uri.parse(pdfUrl!).data!.contentAsBytes(),
              ),
            ),
    );
  }
}
