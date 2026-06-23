import 'package:gestop/app/features/home/domain/entities/categoria_tipo_documento_entity.dart';

class CategoriaTipoDocumentoModel extends CategoriaTipoDocumentoEntity {
  const CategoriaTipoDocumentoModel({
    required super.id,
    required super.nome,
    required super.ativo,
  });
  factory CategoriaTipoDocumentoModel.fromJson(Map<String, dynamic> json) {
    return CategoriaTipoDocumentoModel(
      id: json['id'] as int,
      nome: json['nome'] as String,
      ativo: json['ativo'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'nome': nome, 'ativo': ativo};
  }
}
