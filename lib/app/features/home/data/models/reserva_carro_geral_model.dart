import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_geral_entity.dart';

class ReservaCarroGeralModel extends ReservaCarroGeralEntity {
  const ReservaCarroGeralModel({required super.data, super.pagination});

  factory ReservaCarroGeralModel.fromJson(Map<String, dynamic> json) {
    return ReservaCarroGeralModel(
      pagination: json['pagination'] != null
          ? PaginacaoModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
      data: json['data'] != null
          ? (json['data'] as List)
                .map(
                  (e) => ReservaCarroModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
    );
  }
}
