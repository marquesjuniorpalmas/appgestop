import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';

class TipoPessoaModel extends TipoPessoaEntity {
  const TipoPessoaModel({required super.id, required super.nome});

  factory TipoPessoaModel.fromJson(Map<String, dynamic> json) {
    return TipoPessoaModel(id: json['id'] as int, nome: json['nome'] as String);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'nome': nome};
  }
}
