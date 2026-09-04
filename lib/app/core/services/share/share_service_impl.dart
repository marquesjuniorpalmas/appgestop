import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'share_service.dart';

class ShareServiceImpl implements ShareService {
  @override
  Future<void> sharePdf({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final directory = await getTemporaryDirectory();
    final filePath = '${directory.path}/$fileName.pdf';
    final file = File(filePath);

    await file.writeAsBytes(bytes, flush: true);

    final params = ShareParams(
      text: 'Segue em anexo o arquivo $fileName.pdf',
      files: [XFile(filePath)],
    );

    await SharePlus.instance.share(params);
  }

  @override
  Future<void> downloadPdf({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final String? outputFile = await FilePicker.saveFile(
      dialogTitle: 'Salvar PDF',
      fileName: '$fileName.pdf',
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      bytes: bytes,
    );

    if (outputFile != null) {
      final file = File(outputFile);
      if (!await file.exists()) {
        await file.writeAsBytes(bytes, flush: true);
      }
    }
  }
}