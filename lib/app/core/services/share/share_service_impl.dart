// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';

import 'share_service.dart';

class ShareServiceImpl implements ShareService {
  final ClientService clientService;
  final ResultMessageService resultMessageService;
  ShareServiceImpl({
    required this.clientService,
    required this.resultMessageService,
  });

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

  @override
  Future<void> copyTextLink(String text, String title, String message) async {
    await Clipboard.setData(ClipboardData(text: text));
    final result = await Clipboard.getData('text/plain');
    if (result != null) {
      resultMessageService.showMessageSuccess(title, message);
    }
  }

  @override
  Future<void> shareTextLink(String text) async {
    final params = ShareParams(text: text);
    await SharePlus.instance.share(params);
  }
}
