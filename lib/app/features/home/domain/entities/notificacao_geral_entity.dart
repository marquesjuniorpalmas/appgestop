import 'package:equatable/equatable.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';

class NotificacaoGeralEntity extends Equatable {
  final PaginacaoEntity? pagination;
  final List<NotificacaoEntity> data;
  const NotificacaoGeralEntity({this.pagination, required this.data});

  @override
  List<Object?> get props => [pagination, data];
}