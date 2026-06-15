import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';

class NotificacaoModel extends NotificacaoEntity {
  const NotificacaoModel({
    required super.id,
    required super.subject,
    required super.message,
    required super.dtMessage,
    super.actionUrl,
    required super.checked,
  });
  factory NotificacaoModel.fromJson(Map<String, dynamic> json) {
    return NotificacaoModel(
      id: json['id'] as int,
      subject: json['subject'] as String,
      message: json['message'] as String,
      dtMessage: json['dt_message'] as String,
      actionUrl: json['action_url'] as String?,
      checked: json['checked'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'subject': subject,
      'message': message,
      'dt_message': dtMessage,
      'action_url': actionUrl,
      'checked': checked,
    };
  }
}
