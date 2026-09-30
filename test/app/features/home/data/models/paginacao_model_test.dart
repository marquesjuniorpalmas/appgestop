import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';

void main() {
  group('PaginacaoModel', () {
    const tPaginacaoModel = PaginacaoModel(
      currentPage: 1,
      perPage: 10,
      totalItems: 50,
      totalPages: 5,
    );

    final tPaginacaoJson = {
      'current_page': 1,
      'per_page': 10,
      'total_items': 50,
      'total_pages': 5,
    };

    test('deve ser uma subclasse de PaginacaoEntity', () {
      expect(tPaginacaoModel, isA<PaginacaoEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar PaginacaoModel corretamente quando json for válido',
        () {
          final result = PaginacaoModel.fromJson(tPaginacaoJson);

          expect(result, isA<PaginacaoModel>());
          expect(result.currentPage, 1);
          expect(result.perPage, 10);
          expect(result.totalItems, 50);
          expect(result.totalPages, 5);
        },
      );

      test(
        'deve lançar TypeError quando current_page for inválido',
        () {
          final json = {
            'current_page': '1', 
            'per_page': 10,
            'total_items': 50,
            'total_pages': 5,
          };

          expect(
            () => PaginacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando per_page for inválido',
        () {
          final json = {
            'current_page': 1,
            'per_page': '10', 
            'total_items': 50,
            'total_pages': 5,
          };

          expect(
            () => PaginacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando total_items for inválido',
        () {
          final json = {
            'current_page': 1,
            'per_page': 10,
            'total_items': '50',
            'total_pages': 5,
          };

          expect(
            () => PaginacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando total_pages for inválido',
        () {
          final json = {
            'current_page': 1,
            'per_page': 10,
            'total_items': 50,
            'total_pages': '5', 
          };

          expect(
            () => PaginacaoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter PaginacaoModel para Map<String, dynamic> corretamente',
        () {
          final result = tPaginacaoModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tPaginacaoJson);
        },
      );

      test(
        'deve conter todas as chaves esperadas no JSON gerado',
        () {
          final result = tPaginacaoModel.toJson();

          expect(
            result.keys,
            containsAll([
              'current_page',
              'per_page',
              'total_items',
              'total_pages',
            ]),
          );
        },
      );
    });
  });
}