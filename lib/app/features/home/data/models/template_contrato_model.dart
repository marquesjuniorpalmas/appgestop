import 'package:gestop/app/features/home/domain/entities/template_contrato_entity.dart';

class TemplateContratoModel extends TemplateContratoEntity {
  const TemplateContratoModel({
    required super.id,
    required super.nome,
    required super.codigo,
  });

  factory TemplateContratoModel.fromJson(Map<String, dynamic> json) {
    return TemplateContratoModel(
      id: json['id'] as int,
      nome: json['nome'] as String,
      codigo: json['codigo'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'nome': nome, 'codigo': codigo};
  }
}
