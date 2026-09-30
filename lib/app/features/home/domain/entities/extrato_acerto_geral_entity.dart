// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';

class ExtratoAcertoGeralEntity extends Equatable{
  final PaginacaoEntity? pagination;
  final List<ExtratoAcertoEntity> data;
  const ExtratoAcertoGeralEntity({this.pagination, required this.data});

  @override
  List<Object?> get props => [pagination, data];
}
