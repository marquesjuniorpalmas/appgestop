import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';

class ExtratoAcertoModel extends ExtratoAcertoEntity {
  const ExtratoAcertoModel({
    required super.id,
    required super.dataacerto,
    required super.codigo,
    required super.situacao,
    required super.situacaoId,
  });

  factory ExtratoAcertoModel.fromJson(Map<String, dynamic> json) {
    return ExtratoAcertoModel(
      id: json['id'] as int,
      dataacerto: json['dataacerto'] as String,
      codigo: json['codigo'] as int,
      situacao: json['situacao'] as String,
      situacaoId: json['situacao_id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'dataacerto': dataacerto,
      'codigo': codigo,
      'situacao': situacao,
      'situacao_id': situacaoId,
    };
  }
}
