
import 'package:gestop/app/features/home/data/models/notificacao_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_geral_entity.dart';

class NotificacaoGeralModel extends NotificacaoGeralEntity{
  const NotificacaoGeralModel({required super.data, super.pagination});
  
  factory NotificacaoGeralModel.fromJson(Map<String, dynamic> json) {
    return NotificacaoGeralModel(
      pagination: json['pagination'] != null
          ? PaginacaoModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
      data: json['data'] != null
          ? (json['data'] as List)
                .map(
                  (e) =>
                      NotificacaoModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
    );
  }
}