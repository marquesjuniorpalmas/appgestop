import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_geral_entity.dart';

class CarroGeralModel extends CarroGeralEntity {
  const CarroGeralModel({required super.data, super.pagination});

  factory CarroGeralModel.fromJson(Map<String, dynamic> json) {
    return CarroGeralModel(
      pagination: json['pagination'] != null
          ? PaginacaoModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
      data: json['data'] != null
          ? (json['data'] as List)
                .map((e) => CarroModel.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
    );
  }
}
