
import 'package:gestop/app/features/home/data/models/contrato_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_geral_entity.dart';

class ContratoGeralModel extends ContratoGeralEntity{
  const ContratoGeralModel({required super.data, super.pagination});

  factory ContratoGeralModel.fromJson(Map<String, dynamic> json) {
    return ContratoGeralModel(
      pagination: json['pagination'] != null
          ? PaginacaoModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
      data: json['data'] != null
          ? (json['data'] as List)
                .map(
                  (e) =>
                      ContratoModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
    );
  }
}