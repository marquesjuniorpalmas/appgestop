import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';

class PessoaDocumentoModel extends PessoaDocumentoEntity {
  const PessoaDocumentoModel({
    required super.id,
    required super.pessoaId,
    required super.caminho,
    required super.observacao,
  });

  factory PessoaDocumentoModel.fromJson(Map<String, dynamic> json) {
    return PessoaDocumentoModel(
      id: json['id'] as int,
      pessoaId: json['pessoa_id'] as int,
      caminho: json['caminho'] as String,
      observacao: json['observacao'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'pessoa_id': pessoaId,
      'caminho': caminho,
      'observacao': observacao,
    };
  }
}
