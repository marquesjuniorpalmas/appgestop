// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:gestop/app/core/services/client/client_service.dart';

import 'share_service.dart';

class ShareServiceImpl implements ShareService {
  final ClientService clientService;
  ShareServiceImpl({required this.clientService});

  @override
  Future<void> sharePdf(Uint8List bytes, String fileName) async {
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
  Future<void> downloadPdf(Uint8List bytes, String fileName) async {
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

  @override
  Future<void> downloadFileFromUrl(String url) async {
    final Response response = await clientService.get(
      url,
      responseType: ResponseType.bytes,
    );

    final fileName = url.split('/').last.split('?').first;
    final extension = fileName.contains('.') ? fileName.split('.').last : '';

    final Uint8List bytes = Uint8List.fromList(response.data);

    final String? outputFile = await FilePicker.saveFile(
      dialogTitle: 'Salvar Arquivo',
      fileName: fileName,
      type: extension.isNotEmpty ? FileType.custom : FileType.any,
      allowedExtensions: extension.isNotEmpty ? [extension] : null,
      bytes: bytes,
    );

    if (outputFile != null) {
      final file = File(outputFile);
      if (!await file.exists()) {
        await file.writeAsBytes(bytes, flush: true);
      }
    }
  }

  @override
  Future<void> shareFileFromUrl(String url) async {
    final Response response = await clientService.get(
      url,
      responseType: ResponseType.bytes,
    );
    final directory = await getTemporaryDirectory();
    final fileName = url.split('/').last.split('?').first;
    final path = "${directory.path}/$fileName";
    final file = File(path);
    await file.writeAsBytes(response.data);
    final params = ShareParams(
      text: "Segue em anexo o arquivo $fileName",
      files: [XFile(path)],
    );
    await SharePlus.instance.share(params);
  }
}
