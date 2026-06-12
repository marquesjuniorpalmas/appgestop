import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';

class PessoaDocumentoModel extends PessoaDocumentoEntity {
  const PessoaDocumentoModel({
    required super.id,
    required super.pessoaId,
    required super.pessoaDocumentosId,
    required super.caminho,
    required super.status,
    required super.observacao,
  });

  factory PessoaDocumentoModel.fromJson(Map<String, dynamic> json) {
    return PessoaDocumentoModel(
      id: json['id'] as int,
      pessoaId: json['pessoa_id'] as int,
      pessoaDocumentosId: json['pessoa_documentos_id'] as int,
      caminho: json['caminho'] as String,
      status: json['status'] as String,
      observacao: json['observacao'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'pessoa_id': pessoaId,
      'pessoa_documentos_id': pessoaDocumentosId,
      'caminho': caminho,
      'status': status,
      'observacao': observacao,
    };
  }
}
