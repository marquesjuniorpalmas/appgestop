// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class NotificacaoEntity extends Equatable {
  final int id;
  final String subject;
  final String message;
  final String dtMessage;
  final String? actionUrl;
  final String checked;
  const NotificacaoEntity({
    required this.id,
    required this.subject,
    required this.message,
    required this.dtMessage,
    this.actionUrl,
    required this.checked,
  });

  @override
  List<Object?> get props => [id, subject, message, dtMessage, actionUrl, checked];

  NotificacaoEntity copyWith({
    int? id,
    String? subject,
    String? message,
    String? dtMessage,
    String? actionUrl,
    String? checked,
  }) {
    return NotificacaoEntity(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      message: message ?? this.message,
      dtMessage: dtMessage ?? this.dtMessage,
      actionUrl: actionUrl ?? this.actionUrl,
      checked: checked ?? this.checked,
    );
  }
}
