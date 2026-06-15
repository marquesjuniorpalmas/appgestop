import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/notificacao_model.dart';

void main() {
  group('NotificacaoModel', () {
    group('fromJson', () {
      test(
        'deve criar NotificacaoModel corretamente quando json for válido',
        () {
          final json = {
            'id': 1,
            'subject': 'Documento Enviado',
            'message': 'Seu documento foi recebido',
            'dt_message': '14:50 15/06/2026',
            'action_url': '/documentos',
            'checked': 'N',
          };

          final result = NotificacaoModel.fromJson(json);

          expect(result.id, 1);
          expect(result.subject, 'Documento Enviado');
          expect(result.message, 'Seu documento foi recebido');
          expect(result.dtMessage, '14:50 15/06/2026');
          expect(result.actionUrl, '/documentos');
          expect(result.checked, 'N');
        },
      );

      test(
        'deve criar NotificacaoModel com actionUrl nula',
        () {
          final json = {
            'id': 1,
            'subject': 'Documento Enviado',
            'message': 'Seu documento foi recebido',
            'dt_message': '14:50 15/06/2026',
            'action_url': null,
            'checked': 'N',
          };

          final result = NotificacaoModel.fromJson(json);

          expect(result.id, 1);
          expect(result.subject, 'Documento Enviado');
          expect(result.message, 'Seu documento foi recebido');
          expect(result.dtMessage, '14:50 15/06/2026');
          expect(result.actionUrl, isNull);
          expect(result.checked, 'N');
        },
      );

      test(
        'deve lançar TypeError quando id for String',
        () {
          final json = {
            'id': '1',
            'subject': 'Documento Enviado',
            'message': 'Seu documento foi recebido',
            'dt_message': '14:50 15/06/2026',
            'action_url': '/documentos',
            'checked': 'N',
          };

          expect(
            () => NotificacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando subject for inválido',
        () {
          final json = {
            'id': 1,
            'subject': 123,
            'message': 'Seu documento foi recebido',
            'dt_message': '14:50 15/06/2026',
            'action_url': '/documentos',
            'checked': 'N',
          };

          expect(
            () => NotificacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando message for inválido',
        () {
          final json = {
            'id': 1,
            'subject': 'Documento Enviado',
            'message': 123,
            'dt_message': '14:50 15/06/2026',
            'action_url': '/documentos',
            'checked': 'N',
          };

          expect(
            () => NotificacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando dt_message for inválido',
        () {
          final json = {
            'id': 1,
            'subject': 'Documento Enviado',
            'message': 'Seu documento foi recebido',
            'dt_message': 123,
            'action_url': '/documentos',
            'checked': 'N',
          };

          expect(
            () => NotificacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando checked for inválido',
        () {
          final json = {
            'id': 1,
            'subject': 'Documento Enviado',
            'message': 'Seu documento foi recebido',
            'dt_message': '14:50 15/06/2026',
            'action_url': '/documentos',
            'checked': 1,
          };

          expect(
            () => NotificacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter NotificacaoModel para Map<String, dynamic>',
        () {
          const model = NotificacaoModel(
            id: 1,
            subject: 'Documento Enviado',
            message: 'Seu documento foi recebido',
            dtMessage: '14:50 15/06/2026',
            actionUrl: '/documentos',
            checked: 'N',
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 1,
              'subject': 'Documento Enviado',
              'message': 'Seu documento foi recebido',
              'dt_message': '14:50 15/06/2026',
              'action_url': '/documentos',
              'checked': 'N',
            },
          );
        },
      );

      test(
        'deve converter NotificacaoModel para Map com actionUrl nula',
        () {
          const model = NotificacaoModel(
            id: 1,
            subject: 'Documento Enviado',
            message: 'Seu documento foi recebido',
            dtMessage: '14:50 15/06/2026',
            actionUrl: null,
            checked: 'N',
          );

          final result = model.toJson();

          expect(result['action_url'], isNull);
        },
      );
    });
  });
}