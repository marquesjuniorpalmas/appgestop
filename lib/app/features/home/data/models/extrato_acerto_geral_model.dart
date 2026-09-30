
import 'package:gestop/app/features/home/data/models/extrato_acerto_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_geral_entity.dart';

class ExtratoAcertoGeralModel extends ExtratoAcertoGeralEntity{
  const ExtratoAcertoGeralModel({required super.data, super.pagination});

  factory ExtratoAcertoGeralModel.fromJson(Map<String, dynamic> json) {
    return ExtratoAcertoGeralModel(
      pagination: json['pagination'] != null
          ? PaginacaoModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
      data: json['data'] != null
          ? (json['data'] as List)
                .map(
                  (e) =>
                      ExtratoAcertoModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
    );
  }
}