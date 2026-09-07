import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';

class PessoaDocumentoModel extends PessoaDocumentoEntity {
  const PessoaDocumentoModel({
    required super.id,
    required super.pessoaId,
    required super.caminho,
    required super.observacao,
    super.statusId,
    super.tipoDocumentosId,
    super.tipoDocumentoNome,
    super.status,
  });

  factory PessoaDocumentoModel.fromJson(Map<String, dynamic> json) {
    return PessoaDocumentoModel(
      id: json['id'] as int,
      pessoaId: json['pessoa_id'] as int,
      caminho: json['caminho'] as String,
      observacao: json['observacao'] as String?,
      tipoDocumentosId: json['tipo_documentos_id'] as int?,
      tipoDocumentoNome: json['tipo_documento_nome'] as String?,
      status: json['status'] as String?,
      statusId: json['status_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'pessoa_id': pessoaId,
      'caminho': caminho,
      'observacao': observacao,
      'tipo_documentos_id': tipoDocumentosId,
      'tipo_documento_nome': tipoDocumentoNome,
      'status': status,
      'status_id': statusId,
    };
  }
}
