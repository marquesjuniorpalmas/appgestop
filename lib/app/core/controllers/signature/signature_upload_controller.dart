import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:mobx/mobx.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signature/signature.dart';
import 'package:uikit/uikit.dart';
part 'signature_upload_controller.g.dart';

class SignatureUploadController = SignatureUploadControllerBase with _$SignatureUploadController;

abstract class SignatureUploadControllerBase with Store {
  late final SignatureController signatureController;

  SignatureUploadControllerBase({
    Color penColor = ColorToken.primary,
    double penStrokeWidth = 3.0,
    Color exportBackgroundColor = ColorToken.transparent,
  }) {
    signatureController = SignatureController(
      penColor: penColor,
      penStrokeWidth: penStrokeWidth,
      exportBackgroundColor: exportBackgroundColor,
    );
  }

  @observable
  File? file;

  @observable
  bool isClicked = false;

  @computed
  File? get selectedFile => file != null ? File(file!.path) : null;

  @computed
  bool get hasSignature => file != null || signatureController.isNotEmpty;

  @computed
  String? get fileName {
    if (file == null) return null;
    return file!.path.split('/').last;
  }

  @action
  void clicked() {
    if (file == null && signatureController.isEmpty) {
      isClicked = true;
    } else {
      isClicked = false;
    }
  }

  @action
  Future<File?> saveSignature({String fileNamePrefix = 'assinatura'}) async {
    if (signatureController.isEmpty) {
      isClicked = true;
      return null;
    }

    final bytes = await signatureController.toPngBytes();

    if (bytes == null || bytes.isEmpty) {
      return null;
    }

    final directory = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final filePath = '${directory.path}/${fileNamePrefix}_$timestamp.png';

    final generatedFile = File(filePath);
    await generatedFile.writeAsBytes(bytes, flush: true);

    file = generatedFile;
    isClicked = false;

    return file;
  }

  @action
  void clearSignature() {
    signatureController.clear();
    file = null;
    isClicked = false;
  }

  @action
  Future<void> clearCache() async {
    if (file != null && await file!.exists()) {
      await file!.delete();
    }
    clearSignature();
  }

  void dispose() {
    signatureController.dispose();
  }
}