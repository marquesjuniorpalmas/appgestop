// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:equatable/equatable.dart';

class PessoaDocumentoRegisterParam extends Equatable {
  final String tipoDocumento;
  final File documento;
  final String? observacao;
  const PessoaDocumentoRegisterParam({
    required this.tipoDocumento,
    required this.documento,
    this.observacao,
  });
  
  @override
  List<Object?> get props => [tipoDocumento, documento, observacao];
}
