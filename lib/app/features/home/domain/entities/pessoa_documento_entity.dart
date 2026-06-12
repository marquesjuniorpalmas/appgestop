// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class PessoaDocumentoEntity extends Equatable {
  final int id;
  final int pessoaId;
  final int pessoaDocumentosId;
  final String caminho;
  final String status;
  final String? observacao;
  const PessoaDocumentoEntity({
    required this.id,
    required this.pessoaId,
    required this.pessoaDocumentosId,
    required this.caminho,
    required this.status,
    this.observacao,
  });

  @override
  List<Object?> get props => [
    id,
    pessoaId,
    pessoaDocumentosId,
    caminho,
    status,
    observacao,
  ];
}
