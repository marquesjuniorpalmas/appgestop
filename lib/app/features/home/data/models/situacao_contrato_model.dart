import 'package:gestop/app/features/home/domain/entities/situacao_contrato_entity.dart';

class SituacaoContratoModel extends SituacaoContratoEntity {
  const SituacaoContratoModel({required super.id, required super.nome});
  factory SituacaoContratoModel.fromJson(Map<String, dynamic> json) {
    return SituacaoContratoModel(
      id: json['id'] as int,
      nome: json['nome'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'nome': nome};
  }
}
