// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class PessoaDocumentoEntity extends Equatable {
  final int id;
  final int pessoaId;
  final String caminho;
  final int? tipoDocumentosId;
  final String? tipoDocumentoNome;
  final String? status;
  final String? statusId;
  final String? observacao;
  const PessoaDocumentoEntity({
    required this.id,
    required this.pessoaId,
    required this.caminho,
    this.tipoDocumentosId,
    this.tipoDocumentoNome,
    this.status,
    this.statusId,
    this.observacao,
  });

  @override
  List<Object?> get props => [
    id,
    pessoaId,
    caminho,
    tipoDocumentosId,
    tipoDocumentoNome,
    status,
    statusId,
    observacao,
  ];
}
