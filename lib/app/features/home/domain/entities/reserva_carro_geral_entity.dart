// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';

class ReservaCarroGeralEntity extends Equatable {
  final PaginacaoEntity? pagination;
  final List<ReservaCarroEntity> data;
  const ReservaCarroGeralEntity({this.pagination, required this.data});

  @override
  List<Object?> get props => [pagination, data];
}
