import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/notificacao_geral_model.dart';
import 'package:gestop/app/features/home/data/models/notificacao_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_geral_entity.dart';

void main() {
  group('NotificacaoGeralModel', () {
    final tNotificacaoJson = <String, dynamic>{
      'id': 101,
      'subject': 'Nova mensagem',
      'message': 'Você recebeu uma nova notificação no sistema.',
      'dt_message': '2026-10-03 08:30:00',
      'action_url': 'https://app.gestop.com.br/notificacoes/101',
      'checked': 'N',
    };

    final tPaginacaoJson = <String, dynamic>{
      'current_page': 1,
      'per_page': 10,
      'total_items': 50,
      'total_pages': 5,
    };

    final tNotificacaoModel = NotificacaoModel.fromJson(tNotificacaoJson);
    final tPaginacaoModel = PaginacaoModel.fromJson(tPaginacaoJson);

    final tNotificacaoGeralModel = NotificacaoGeralModel(
      data: [tNotificacaoModel],
      pagination: tPaginacaoModel,
    );

    test('deve ser uma subclasse de NotificacaoGeralEntity', () {
      expect(tNotificacaoGeralModel, isA<NotificacaoGeralEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar NotificacaoGeralModel corretamente com todos os campos válidos',
        () {
          final json = {
            'data': [tNotificacaoJson],
            'pagination': tPaginacaoJson,
          };

          final result = NotificacaoGeralModel.fromJson(json);

          expect(result, isA<NotificacaoGeralModel>());
          expect(result.data, isA<List<NotificacaoModel>>());
          expect(result.data.length, 1);
          expect(result.data.first.id, 101);
          expect(result.data.first.subject, 'Nova mensagem');
          expect(result.pagination, isA<PaginacaoModel>());
          expect(result.pagination?.currentPage, 1);
        },
      );

      test(
        'deve criar NotificacaoGeralModel com lista vazia e pagination nula quando ambos forem null',
        () {
          final json = <String, dynamic>{
            'data': null,
            'pagination': null,
          };

          final result = NotificacaoGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve criar NotificacaoGeralModel com lista vazia de data quando json for um Map vazio',
        () {
          final json = <String, dynamic>{};

          final result = NotificacaoGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve criar NotificacaoGeralModel aceitando item de notificação com action_url nulo',
        () {
          final json = {
            'data': [
              {
                'id': 102,
                'subject': 'Aviso de Atualização',
                'message': 'Manutenção programada no sistema.',
                'dt_message': '2026-10-03 09:00:00',
                'action_url': null,
                'checked': 'S',
              }
            ],
            'pagination': tPaginacaoJson,
          };

          final result = NotificacaoGeralModel.fromJson(json);

          expect(result.data.first.id, 102);
          expect(result.data.first.actionUrl, isNull);
        },
      );

      test(
        'deve lançar TypeError quando data não for uma List',
        () {
          final json = {
            'data': 'lista_invalida',
            'pagination': tPaginacaoJson,
          };

          expect(
            () => NotificacaoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de data tiver estrutura de NotificacaoModel inválida',
        () {
          final json = {
            'data': [
              {
                'id': '101', 
                'subject': 'Assunto',
                'message': 'Mensagem',
                'dt_message': '2026-10-03',
                'checked': 'N',
              }
            ],
            'pagination': tPaginacaoJson,
          };

          expect(
            () => NotificacaoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination não for um Map<String, dynamic>',
        () {
          final json = {
            'data': [tNotificacaoJson],
            'pagination': 'paginacao_invalida',
          };

          expect(
            () => NotificacaoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination contiver campo com tipo inválido',
        () {
          final json = {
            'data': [tNotificacaoJson],
            'pagination': {
              'current_page': '1', 
              'per_page': 10,
              'total_items': 50,
              'total_pages': 5,
            },
          };

          expect(
            () => NotificacaoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });
  });
}