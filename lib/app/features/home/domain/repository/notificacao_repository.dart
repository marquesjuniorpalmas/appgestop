import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class NotificacaoRepository {
  AsyncResult<List<NotificacaoEntity>> listMe();
  AsyncResult<List<NotificacaoEntity>> markAllAsRead();
  AsyncResult<NotificacaoEntity> markAsRead(int param);
}
