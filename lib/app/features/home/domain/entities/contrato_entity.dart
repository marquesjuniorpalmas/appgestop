// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:gestop/app/features/home/domain/entities/situacao_contrato_entity.dart';
import 'package:gestop/app/features/home/domain/entities/template_contrato_entity.dart';

class ContratoEntity {
  final int id;
  final int situacaoContratoId;
  final String? dataAssinatura;
  final String? vigenciaInicio;
  final String? vigenciaFinal;
  final String? caminhocontrato;
  final TemplateContratoEntity template;
  final SituacaoContratoEntity situacao;
  ContratoEntity({
    required this.id,
    required this.situacaoContratoId,
    this.dataAssinatura,
    this.vigenciaInicio,
    this.vigenciaFinal,
    this.caminhocontrato,
    required this.template,
    required this.situacao,
  });
}
