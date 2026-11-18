import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_geral_model.dart'; // Ajuste o import conforme a estrutura do seu projeto
import 'package:gestop/app/features/home/data/models/reserva_carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_geral_entity.dart';

void main() {
  group('ReservaCarroGeralModel', () {
    final tReservaCarroJson = <String, dynamic>{
      'id': 1,
      'pessoa_id': 10,
      'carro_id': 5,
      'data_devolucao_aceita': '2026-10-10',
      'tipo_reserva': 'Padrão',
      'comprovante_transferencia': 'comprovante.pdf',
      'data_criacao': '2026-10-01 10:00:00',
      'data_atualizacao': '2026-10-02 12:00:00',
      'carros': [],
    };

    final tPaginacaoJson = <String, dynamic>{
      'current_page': 1,
      'per_page': 10,
      'total_items': 25,
      'total_pages': 3,
    };

    final tReservaCarroModel = ReservaCarroModel.fromJson(tReservaCarroJson);
    final tPaginacaoModel = PaginacaoModel.fromJson(tPaginacaoJson);

    final tReservaCarroGeralModel = ReservaCarroGeralModel(
      data: [tReservaCarroModel],
      pagination: tPaginacaoModel,
    );

    test('deve ser uma subclasse de ReservaCarroGeralEntity', () {
      expect(tReservaCarroGeralModel, isA<ReservaCarroGeralEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar ReservaCarroGeralModel corretamente com todos os campos válidos',
        () {
          final json = {
            'data': [tReservaCarroJson],
            'pagination': tPaginacaoJson,
          };

          final result = ReservaCarroGeralModel.fromJson(json);

          expect(result, isA<ReservaCarroGeralModel>());
          expect(result.data, isA<List<ReservaCarroModel>>());
          expect(result.data.length, 1);
          expect(result.data.first.id, 1);
          expect(result.pagination, isA<PaginacaoModel>());
          expect(result.pagination?.currentPage, 1);
        },
      );

      test(
        'deve criar ReservaCarroGeralModel com lista vazia e pagination nula quando ambos forem null',
        () {
          final json = <String, dynamic>{
            'data': null,
            'pagination': null,
          };

          final result = ReservaCarroGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve criar ReservaCarroGeralModel com lista vazia de data quando json for um Map vazio',
        () {
          final json = <String, dynamic>{};

          final result = ReservaCarroGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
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
            () => ReservaCarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de data tiver estrutura de ReservaCarroModel inválida',
        () {
          final json = {
            'data': [
              {
                'id': '1', 
                'pessoa_id': 10,
                'carro_id': 5,
                'data_devolucao_aceita': '2026-10-10',
                'tipo_reserva': 'Padrão',
                'comprovante_transferencia': 'comprovante.pdf',
                'data_criacao': '2026-10-01 10:00:00',
                'data_atualizacao': '2026-10-02 12:00:00',
              }
            ],
            'pagination': tPaginacaoJson,
          };

          expect(
            () => ReservaCarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination não for um Map<String, dynamic>',
        () {
          final json = {
            'data': [tReservaCarroJson],
            'pagination': 'paginacao_invalida',
          };

          expect(
            () => ReservaCarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination contiver campo com tipo inválido',
        () {
          final json = {
            'data': [tReservaCarroJson],
            'pagination': {
              'current_page': '1', 
              'per_page': 10,
              'total_items': 25,
              'total_pages': 3,
            },
          };

          expect(
            () => ReservaCarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });
  });
}