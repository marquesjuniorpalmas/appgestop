import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/cartao_frota_model.dart';
import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';

void main() {
  group('CartaoFrotaModel', () {
    final tCartaoFrotaModelJson = {
      'id': 1,
      'administradora': 'Galp',
      'validade': '12/2028',
      'cartao': '123456789',
      'frota': 'Frota 01',
      'pin': '1234',
      'situacao': 'Ativo',
    };

    const tCartaoFrotaModel = CartaoFrotaModel(
      id: 1,
      administradora: 'Galp',
      validade: '12/2028',
      cartao: '123456789',
      frota: 'Frota 01',
      pin: '1234',
      situacao: 'Ativo',
    );

    test('deve ser uma subclasse de CartaoFrotaEntity', () {
      expect(tCartaoFrotaModel, isA<CartaoFrotaEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar CartaoFrotaModel corretamente quando todos os campos estiverem preenchidos',
        () {
          final result = CartaoFrotaModel.fromJson(tCartaoFrotaModelJson);

          expect(result, isA<CartaoFrotaModel>());
          expect(result.id, 1);
          expect(result.administradora, 'Galp');
          expect(result.validade, '12/2028');
          expect(result.cartao, '123456789');
          expect(result.frota, 'Frota 01');
          expect(result.pin, '1234');
          expect(result.situacao, 'Ativo');
        },
      );

      test(
        'deve aplicar TextConstant.unavailable quando os campos opcionais de texto forem nulos no json',
        () {
          final json = {
            'id': 1,
            'administradora': null,
            'validade': null,
            'cartao': null,
            'frota': null,
            'pin': null,
            'situacao': null,
          };

          final result = CartaoFrotaModel.fromJson(json);

          expect(result, isA<CartaoFrotaModel>());
          expect(result.id, 1);
          expect(result.administradora, TextConstant.unavailable);
          expect(result.validade, TextConstant.unavailable);
          expect(result.cartao, TextConstant.unavailable);
          expect(result.frota, TextConstant.unavailable);
          expect(result.pin, TextConstant.unavailable);
          expect(result.situacao, TextConstant.unavailable);
        },
      );

      test(
        'deve lançar TypeError quando id for String (tipo incompatível)',
        () {
          final json = {
            'id': '1', // Esperado int
          };

          expect(
            () => CartaoFrotaModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando administradora não for String',
        () {
          final json = {
            'id': 1,
            'administradora': 12345, // Esperado String?
          };

          expect(
            () => CartaoFrotaModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter CartaoFrotaModel para Map<String, dynamic> corretamente',
        () {
          final result = tCartaoFrotaModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tCartaoFrotaModelJson);
        },
      );

      test(
        'deve conter todas as chaves esperadas no JSON gerado',
        () {
          final result = tCartaoFrotaModel.toJson();

          expect(
            result.keys,
            containsAll([
              'id',
              'administradora',
              'validade',
              'cartao',
              'frota',
              'pin',
              'situacao',
            ]),
          );
        },
      );
    });
  });
}