import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_geral_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class NotificacaoRepository {
  AsyncResult<NotificacaoGeralEntity> listMe({int page = 1});
  AsyncResult<NotificacaoGeralEntity> markAllAsRead({int page = 1});
  AsyncResult<NotificacaoEntity> markAsRead(int param);
}
