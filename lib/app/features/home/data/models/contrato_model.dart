import 'package:gestop/app/features/home/data/models/situacao_contrato_model.dart';
import 'package:gestop/app/features/home/data/models/template_contrato_model.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_entity.dart';

class ContratoModel extends ContratoEntity {
  ContratoModel({
    required super.id,
    required super.situacaoContratoId,
    required super.template,
    super.caminhocontrato,
    super.dataAssinatura,
    super.vigenciaFinal,
    super.vigenciaInicio,
    required super.situacao,
  });

  factory ContratoModel.fromJson(Map<String, dynamic> json) {
    return ContratoModel(
      id: json['id'] as int,
      situacaoContratoId: json['situacao_contrato_id'] as int,
      caminhocontrato: json['caminhocontrato'] as String?,
      dataAssinatura: json['data_assinatura'] as String?,
      vigenciaFinal: json['vigencia_final'] as String?,
      vigenciaInicio: json['vigencia_inicio'] as String?,
      situacao: SituacaoContratoModel.fromJson(
        json['situacao'] as Map<String, dynamic>,
      ),
      template: TemplateContratoModel.fromJson(
        json['template'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'situacao_contrato_id': situacaoContratoId,
      'caminhocontrato': caminhocontrato,
      'data_assinatura': dataAssinatura,
      'vigencia_final': vigenciaFinal,
      'vigencia_inicio': vigenciaInicio,
      'template': (template as TemplateContratoModel).toJson(),
    };
  }
}
