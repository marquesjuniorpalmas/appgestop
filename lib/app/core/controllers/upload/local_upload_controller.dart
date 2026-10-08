import 'dart:io';

import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobx/mobx.dart';
part 'local_upload_controller.g.dart';

class LocalUploadController = LocalUploadControllerBase
    with _$LocalUploadController;

abstract class LocalUploadControllerBase with Store {
  @observable
  File? file;

  @observable
  bool isSizeValid = true;

  @observable
  bool isPdf = false;

  @observable
  bool isClicked = false;

  File? get selectedFile => file != null ? File(file!.path) : null;

  String? get fileName {
    if (file == null) return null;

    return file!.path.split('/').last;
  }

  @action
  clicked() {
    if (file == null) {
      isClicked = true;
    } else {
      isClicked = false;
    }
  }

  @action
  Future<void> uploadMedia() async {
    final pickedFile = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'pdf'],
      allowMultiple: false,
    );

    if (pickedFile == null) return;

    final result = pickedFile.files.first;
    final maxSizeFile = 10 * 1024 * 1024;
    if (result.size > maxSizeFile) {
      isSizeValid = false;
      return;
    } else {
      isSizeValid = true;
      final newFile = pickedFile.files.first.path.toString();
      final ext = newFile.split('.').last.toLowerCase();
      isPdf = ext == 'pdf' ? true : false;
      file = File(newFile);
    }
  }

  @action
  Future<void> pickImageFromCamera({bool isScanner = false}) async {
    String? imagePath;

    if (isScanner) {
      try {
        final imagesPath = await CunningDocumentScanner.getPictures(
          scannerSource: ScannerSource.camera,
          androidScannerMode: AndroidScannerMode.full,
          iosScannerOptions: IosScannerOptions(
            defaultFilter: IosDocumentFilter.color,
            showFilterBar: true,
          ),
          asPdf: false,
        );

        if (imagesPath != null && imagesPath.isNotEmpty) {
          imagePath = imagesPath.first;
        }
      } catch (e) {
        return;
      }
    } else {
      final ImagePicker picker = ImagePicker();

      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      imagePath = image?.path;
    }

    if (imagePath == null) return;

    final File imageFile = File(imagePath);
    final int fileSizeBytes = await imageFile.length();
    const int maxSizeFile = 10 * 1024 * 1024;

    if (fileSizeBytes > maxSizeFile) {
      isSizeValid = false;
      return;
    }

    isSizeValid = true;
    file = imageFile;
    isPdf = false;
  }

  @action
  Future<void> pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    final File imageFile = File(image.path);
    final int fileSizeBytes = await imageFile.length();
    const int maxSizeFile = 10 * 1024 * 1024; 

    if (fileSizeBytes > maxSizeFile) {
      isSizeValid = false;
      return;
    }

    isSizeValid = true;
    file = imageFile;
    isPdf = false;
  }

  @action
  void removeMedia() {
    file = null;
    isSizeValid = true;
    isPdf = false;
    isClicked = false;
  }

  @action
  Future<void> clearCache() async {
    if (file != null && await file!.exists()) {
      await file!.delete();
    }
    removeMedia();
  }
}
