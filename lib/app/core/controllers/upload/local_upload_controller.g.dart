// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_upload_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LocalUploadController on LocalUploadControllerBase, Store {
  late final _$fileAtom = Atom(
    name: 'LocalUploadControllerBase.file',
    context: context,
  );

  @override
  File? get file {
    _$fileAtom.reportRead();
    return super.file;
  }

  @override
  set file(File? value) {
    _$fileAtom.reportWrite(value, super.file, () {
      super.file = value;
    });
  }

  late final _$isSizeValidAtom = Atom(
    name: 'LocalUploadControllerBase.isSizeValid',
    context: context,
  );

  @override
  bool get isSizeValid {
    _$isSizeValidAtom.reportRead();
    return super.isSizeValid;
  }

  @override
  set isSizeValid(bool value) {
    _$isSizeValidAtom.reportWrite(value, super.isSizeValid, () {
      super.isSizeValid = value;
    });
  }

  late final _$isPdfAtom = Atom(
    name: 'LocalUploadControllerBase.isPdf',
    context: context,
  );

  @override
  bool get isPdf {
    _$isPdfAtom.reportRead();
    return super.isPdf;
  }

  @override
  set isPdf(bool value) {
    _$isPdfAtom.reportWrite(value, super.isPdf, () {
      super.isPdf = value;
    });
  }

  late final _$isClickedAtom = Atom(
    name: 'LocalUploadControllerBase.isClicked',
    context: context,
  );

  @override
  bool get isClicked {
    _$isClickedAtom.reportRead();
    return super.isClicked;
  }

  @override
  set isClicked(bool value) {
    _$isClickedAtom.reportWrite(value, super.isClicked, () {
      super.isClicked = value;
    });
  }

  late final _$uploadMediaAsyncAction = AsyncAction(
    'LocalUploadControllerBase.uploadMedia',
    context: context,
  );

  @override
  Future<void> uploadMedia() {
    return _$uploadMediaAsyncAction.run(() => super.uploadMedia());
  }

  late final _$pickImageFromCameraAsyncAction = AsyncAction(
    'LocalUploadControllerBase.pickImageFromCamera',
    context: context,
  );

  @override
  Future<void> pickImageFromCamera({bool isScanner = false}) {
    return _$pickImageFromCameraAsyncAction.run(
      () => super.pickImageFromCamera(isScanner: isScanner),
    );
  }

  late final _$pickImageFromGalleryAsyncAction = AsyncAction(
    'LocalUploadControllerBase.pickImageFromGallery',
    context: context,
  );

  @override
  Future<void> pickImageFromGallery() {
    return _$pickImageFromGalleryAsyncAction.run(
      () => super.pickImageFromGallery(),
    );
  }

  late final _$clearCacheAsyncAction = AsyncAction(
    'LocalUploadControllerBase.clearCache',
    context: context,
  );

  @override
  Future<void> clearCache() {
    return _$clearCacheAsyncAction.run(() => super.clearCache());
  }

  late final _$LocalUploadControllerBaseActionController = ActionController(
    name: 'LocalUploadControllerBase',
    context: context,
  );

  @override
  dynamic clicked() {
    final _$actionInfo = _$LocalUploadControllerBaseActionController
        .startAction(name: 'LocalUploadControllerBase.clicked');
    try {
      return super.clicked();
    } finally {
      _$LocalUploadControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeMedia() {
    final _$actionInfo = _$LocalUploadControllerBaseActionController
        .startAction(name: 'LocalUploadControllerBase.removeMedia');
    try {
      return super.removeMedia();
    } finally {
      _$LocalUploadControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
file: ${file},
isSizeValid: ${isSizeValid},
isPdf: ${isPdf},
isClicked: ${isClicked}
    ''';
  }
}
