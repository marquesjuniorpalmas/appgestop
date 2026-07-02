import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/tipo_documento_model.dart';

void main() {
  group('TipoDocumentoModel', () {
    group('fromJson', () {
      test(
        'deve criar TipoDocumentoModel corretamente quando json for válido',
        () {
          final json = {
            'id': 1,
            'nome': 'CPF',
            'ativo': true,
            'enviado': true,
          };

          final result = TipoDocumentoModel.fromJson(json);

          expect(result.id, 1);
          expect(result.nome, 'CPF');
          expect(result.ativo, true);
          expect(result.enviado, true);
        },
      );

      test(
        'deve criar TipoDocumentoModel com ativo false',
        () {
          final json = {
            'id': 2,
            'nome': 'RG',
            'ativo': false,
            'enviado': false,
          };

          final result = TipoDocumentoModel.fromJson(json);

          expect(result.id, 2);
          expect(result.nome, 'RG');
          expect(result.ativo, false);
          expect(result.enviado, false);
        },
      );

      test(
        'deve lançar TypeError quando id for String',
        () {
          final json = {
            'id': '1',
            'nome': 'CPF',
            'ativo': true,
            'enviado': true,
          };

          expect(
            () => TipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando nome for inválido',
        () {
          final json = {
            'id': 1,
            'nome': 123,
            'ativo': true,
            'enviado': true,
          };

          expect(
            () => TipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando ativo for String',
        () {
          final json = {
            'id': 1,
            'nome': 'CPF',
            'ativo': 'true',
            'enviado': true,
          };

          expect(
            () => TipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando ativo for inteiro',
        () {
          final json = {
            'id': 1,
            'nome': 'CPF',
            'ativo': 1,
            'enviado': true,
          };

          expect(
            () => TipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter TipoDocumentoModel para Map<String, dynamic>',
        () {
          const model = TipoDocumentoModel(
            id: 1,
            nome: 'CPF',
            ativo: true,
            enviado: true,
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 1,
              'nome': 'CPF',
              'ativo': true,
              'enviado': true,
            },
          );
        },
      );

      test(
        'deve converter TipoDocumentoModel com ativo false',
        () {
          const model = TipoDocumentoModel(
            id: 2,
            nome: 'RG',
            ativo: false,
            enviado: false,
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 2,
              'nome': 'RG',
              'ativo': false,
              'enviado': false,
            },
          );
        },
      );
    });
  });
}