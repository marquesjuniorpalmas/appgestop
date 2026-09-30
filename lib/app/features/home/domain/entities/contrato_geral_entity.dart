import 'package:equatable/equatable.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';

class ContratoGeralEntity extends Equatable {
  final PaginacaoEntity? pagination;
  final List<ContratoEntity> data;
  const ContratoGeralEntity({this.pagination, required this.data});

  @override
  List<Object?> get props => [pagination, data];
}
