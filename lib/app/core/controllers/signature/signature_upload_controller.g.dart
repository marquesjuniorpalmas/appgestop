// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signature_upload_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SignatureUploadController on SignatureUploadControllerBase, Store {
  Computed<File?>? _$selectedFileComputed;

  @override
  File? get selectedFile => (_$selectedFileComputed ??= Computed<File?>(
    () => super.selectedFile,
    name: 'SignatureUploadControllerBase.selectedFile',
  )).value;
  Computed<bool>? _$hasSignatureComputed;

  @override
  bool get hasSignature => (_$hasSignatureComputed ??= Computed<bool>(
    () => super.hasSignature,
    name: 'SignatureUploadControllerBase.hasSignature',
  )).value;
  Computed<String?>? _$fileNameComputed;

  @override
  String? get fileName => (_$fileNameComputed ??= Computed<String?>(
    () => super.fileName,
    name: 'SignatureUploadControllerBase.fileName',
  )).value;

  late final _$fileAtom = Atom(
    name: 'SignatureUploadControllerBase.file',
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

  late final _$isClickedAtom = Atom(
    name: 'SignatureUploadControllerBase.isClicked',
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

  late final _$saveSignatureAsyncAction = AsyncAction(
    'SignatureUploadControllerBase.saveSignature',
    context: context,
  );

  @override
  Future<File?> saveSignature({String fileNamePrefix = 'assinatura'}) {
    return _$saveSignatureAsyncAction.run(
      () => super.saveSignature(fileNamePrefix: fileNamePrefix),
    );
  }

  late final _$clearCacheAsyncAction = AsyncAction(
    'SignatureUploadControllerBase.clearCache',
    context: context,
  );

  @override
  Future<void> clearCache() {
    return _$clearCacheAsyncAction.run(() => super.clearCache());
  }

  late final _$SignatureUploadControllerBaseActionController = ActionController(
    name: 'SignatureUploadControllerBase',
    context: context,
  );

  @override
  void clicked() {
    final _$actionInfo = _$SignatureUploadControllerBaseActionController
        .startAction(name: 'SignatureUploadControllerBase.clicked');
    try {
      return super.clicked();
    } finally {
      _$SignatureUploadControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearSignature() {
    final _$actionInfo = _$SignatureUploadControllerBaseActionController
        .startAction(name: 'SignatureUploadControllerBase.clearSignature');
    try {
      return super.clearSignature();
    } finally {
      _$SignatureUploadControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
file: ${file},
isClicked: ${isClicked},
selectedFile: ${selectedFile},
hasSignature: ${hasSignature},
fileName: ${fileName}
    ''';
  }
}
