import 'dart:typed_data';

abstract interface class ShareService {
  Future<void> sharePdf(Uint8List bytes, String fileName);
  Future<void> downloadPdf(Uint8List bytes, String fileName);
  Future<void> shareFileFromUrl(String url);
  Future<void> downloadFileFromUrl(String url);
  Future<void> copyTextLink(String text, String title, String message);
  Future<void> shareTextLink(String text);
}

