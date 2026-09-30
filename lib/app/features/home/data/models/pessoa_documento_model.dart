import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';

class PessoaDocumentoModel extends PessoaDocumentoEntity {
  const PessoaDocumentoModel({
    required super.id,
    required super.pessoaId,
    required super.caminho,
    super.observacao,
    super.statusId,
    super.tipoDocumentosId,
    super.tipoDocumentoNome,
    super.status,
    super.statusDocumento,
    super.dataEnviado,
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
      statusId: _parseInt(json['status_id']),
      statusDocumento: json['status_documento'] as String?,
      dataEnviado: json['data_enviado'] as String?,
    
    );
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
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
      'status_documento': statusDocumento,
      'data_enviado': dataEnviado,
    };
  }
}
