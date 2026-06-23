import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/categoria_tipo_documento_model.dart';

void main() {
  group('CategoriaTipoDocumentoModel', () {
    group('fromJson', () {
      test(
        'deve criar CategoriaTipoDocumentoModel corretamente quando json for válido',
        () {
          final json = {
            'id': 1,
            'nome': 'Documentos Pessoais',
            'ativo': true,
          };

          final result = CategoriaTipoDocumentoModel.fromJson(json);

          expect(result.id, 1);
          expect(result.nome, 'Documentos Pessoais');
          expect(result.ativo, true);
        },
      );

      test(
        'deve lançar TypeError quando id for String',
        () {
          final json = {
            'id': '1',
            'nome': 'Documentos Pessoais',
            'ativo': true,
          };

          expect(
            () => CategoriaTipoDocumentoModel.fromJson(json),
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
          };

          expect(
            () => CategoriaTipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando ativo for inválido',
        () {
          final json = {
            'id': 1,
            'nome': 'Documentos Pessoais',
            'ativo': 'true',
          };

          expect(
            () => CategoriaTipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando id for nulo',
        () {
          final json = {
            'id': null,
            'nome': 'Documentos Pessoais',
            'ativo': true,
          };

          expect(
            () => CategoriaTipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando nome for nulo',
        () {
          final json = {
            'id': 1,
            'nome': null,
            'ativo': true,
          };

          expect(
            () => CategoriaTipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando ativo for nulo',
        () {
          final json = {
            'id': 1,
            'nome': 'Documentos Pessoais',
            'ativo': null,
          };

          expect(
            () => CategoriaTipoDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter CategoriaTipoDocumentoModel para Map<String, dynamic>',
        () {
          const model = CategoriaTipoDocumentoModel(
            id: 1,
            nome: 'Documentos Pessoais',
            ativo: true,
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 1,
              'nome': 'Documentos Pessoais',
              'ativo': true,
            },
          );
        },
      );

      test(
        'deve manter os valores corretos no Map gerado',
        () {
          const model = CategoriaTipoDocumentoModel(
            id: 99,
            nome: 'Contratos',
            ativo: false,
          );

          final result = model.toJson();

          expect(result['id'], 99);
          expect(result['nome'], 'Contratos');
          expect(result['ativo'], false);
        },
      );
    });
  });
}