import 'package:gestop/app/features/home/domain/entities/tipo_documento_entity.dart';

class TipoDocumentoModel extends TipoDocumentoEntity {
  const TipoDocumentoModel({
    required super.id,
    required super.nome,
    required super.ativo,
    required super.enviado,
  });
  factory TipoDocumentoModel.fromJson(Map<String, dynamic> json) {
    return TipoDocumentoModel(
      id: json['id'] as int,
      nome: json['nome'] as String,
      ativo: json['ativo'] as bool,
      enviado: json['enviado'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'nome': nome, 'ativo': ativo, 'enviado': enviado};
  }
}
