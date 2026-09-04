import 'dart:typed_data';

abstract interface class ShareService {
  Future<void> sharePdf({required Uint8List bytes, required String fileName});
  Future<void> downloadPdf({
    required Uint8List bytes,
    required String fileName,
  });
}
