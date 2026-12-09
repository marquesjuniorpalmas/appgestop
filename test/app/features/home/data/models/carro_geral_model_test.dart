import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_geral_model.dart';
import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_geral_entity.dart';

void main() {
  group('CarroGeralModel', () {
    final tCarroJson = <String, dynamic>{
      'id': 1,
      'data_cobranca_aluguer': '2026-10-01',
      'data_prevista_disponibilidade': '2026-10-05',
      'ano': 2024,
      'entrega_imediata': true,
      'marca': 'Toyota',
      'matricula': 'AA-00-AA',
      'modelo': 'Corolla',
      'status_reserva': 'Disponível',
      'tipo_caixa': 'Automática',
      'tipo_combustivel': 'Gasolina',
      'valor_aluguer': 150.0,
      'valor_caucao': 150.0,
      'reservou_carro': false,
      'tem_carro_reservado': false,
      'status': 'ativo',
    };

    final tPaginacaoJson = <String, dynamic>{
      'current_page': 1,
      'per_page': 10,
      'total_items': 50,
      'total_pages': 5,
    };

    final tCarroModel = CarroModel.fromJson(tCarroJson);
    final tPaginacaoModel = PaginacaoModel.fromJson(tPaginacaoJson);

    final tCarroGeralModel = CarroGeralModel(
      data: [tCarroModel],
      pagination: tPaginacaoModel,
    );

    test('deve ser uma subclasse de CarroGeralEntity', () {
      expect(tCarroGeralModel, isA<CarroGeralEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar CarroGeralModel corretamente com todos os campos válidos',
        () {
          final json = <String, dynamic>{
            'data': [tCarroJson],
            'pagination': tPaginacaoJson,
          };

          final result = CarroGeralModel.fromJson(json);

          expect(result, isA<CarroGeralModel>());
          expect(result.data, isA<List<CarroModel>>());
          expect(result.data.length, 1);
          expect(result.data.first.id, 1);
          expect(result.data.first.marca, 'Toyota');
          expect(result.data.first.ano, 2024);
          expect(result.data.first.entregaImediata, true);
          expect(result.data.first.reservouCarro, isFalse);
          expect(result.data.first.temCarroReservado, isFalse);
          expect(result.data.first.status, 'ativo');
          expect(result.pagination, isA<PaginacaoModel>());
          expect(result.pagination?.currentPage, 1);
        },
      );

      test(
        'deve criar CarroGeralModel com lista vazia e pagination nula quando ambos forem null',
        () {
          final json = <String, dynamic>{
            'data': null,
            'pagination': null,
          };

          final result = CarroGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve criar CarroGeralModel com lista vazia de data quando json for um Map vazio',
        () {
          final json = <String, dynamic>{};

          final result = CarroGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve lançar TypeError quando data não for uma List',
        () {
          final json = <String, dynamic>{
            'data': 'lista_invalida',
            'pagination': tPaginacaoJson,
          };

          expect(
            () => CarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de data tiver campo com tipo inválido em CarroModel',
        () {
          final json = <String, dynamic>{
            'data': [
              <String, dynamic>{
                ...tCarroJson,
                'id': '1',
              },
            ],
            'pagination': tPaginacaoJson,
          };

          expect(
            () => CarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de data tiver campo obrigatório nulo em CarroModel',
        () {
          final json = <String, dynamic>{
            'data': [
              <String, dynamic>{
                ...tCarroJson,
                'status': null,
              },
            ],
            'pagination': tPaginacaoJson,
          };

          expect(
            () => CarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination não for um Map<String, dynamic>',
        () {
          final json = <String, dynamic>{
            'data': [tCarroJson],
            'pagination': 'paginacao_invalida',
          };

          expect(
            () => CarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination contiver campo com tipo inválido',
        () {
          final json = <String, dynamic>{
            'data': [tCarroJson],
            'pagination': <String, dynamic>{
              'current_page': '1',
              'per_page': 10,
              'total_items': 50,
              'total_pages': 5,
            },
          };

          expect(
            () => CarroGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });
  });
}