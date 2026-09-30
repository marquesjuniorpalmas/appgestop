import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/data/models/pessoa_documento_geral_model.dart';
import 'package:gestop/app/features/home/data/models/pessoa_documento_model.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_geral_entity.dart';

void main() {
  group('PessoaDocumentoGeralModel', () {
    final tPessoaDocumentoJson = <String, dynamic>{
      'id': 1,
      'pessoa_id': 100,
      'caminho': '/storage/documentos/cnh.pdf',
      'observacao': 'Documento legível',
      'tipo_documentos_id': 2,
      'tipo_documento_nome': 'CNH',
      'status': 'Aprovado',
      'status_id': 1,
      'status_documento': 'Válido',
      'data_enviado': '2026-09-30',
    };

    final tPaginacaoJson = <String, dynamic>{
      'current_page': 1,
      'per_page': 10,
      'total_items': 50,
      'total_pages': 5,
    };

    final tPessoaDocumentoModel =
        PessoaDocumentoModel.fromJson(tPessoaDocumentoJson);
    final tPaginacaoModel = PaginacaoModel.fromJson(tPaginacaoJson);

    final tPessoaDocumentoGeralModel = PessoaDocumentoGeralModel(
      data: [tPessoaDocumentoModel],
      pagination: tPaginacaoModel,
    );

    test('deve ser uma subclasse de PessoaDocumentoGeralEntity', () {
      expect(tPessoaDocumentoGeralModel, isA<PessoaDocumentoGeralEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar PessoaDocumentoGeralModel corretamente com todos os campos válidos',
        () {
          final json = {
            'data': [tPessoaDocumentoJson],
            'pagination': tPaginacaoJson,
          };

          final result = PessoaDocumentoGeralModel.fromJson(json);

          expect(result, isA<PessoaDocumentoGeralModel>());
          expect(result.data, isA<List<PessoaDocumentoModel>>());
          expect(result.data.length, 1);
          expect(result.data.first.id, 1);
          expect(result.data.first.pessoaId, 100);
          expect(result.data.first.caminho, '/storage/documentos/cnh.pdf');
          expect(result.data.first.tipoDocumentoNome, 'CNH');
          expect(result.pagination, isA<PaginacaoModel>());
          expect(result.pagination?.currentPage, 1);
        },
      );

      test(
        'deve criar PessoaDocumentoGeralModel com lista vazia e pagination nula quando ambos forem null',
        () {
          final json = <String, dynamic>{
            'data': null,
            'pagination': null,
          };

          final result = PessoaDocumentoGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve criar PessoaDocumentoGeralModel com lista vazia de data quando json for um Map vazio',
        () {
          final json = <String, dynamic>{};

          final result = PessoaDocumentoGeralModel.fromJson(json);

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
            () => PessoaDocumentoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de data tiver campo com tipo inválido em PessoaDocumentoModel',
        () {
          final json = {
            'data': [
              {
                'id': '1', 
                'pessoa_id': 100,
                'caminho': '/storage/documentos/cnh.pdf',
              }
            ],
            'pagination': tPaginacaoJson,
          };

          expect(
            () => PessoaDocumentoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination não for um Map<String, dynamic>',
        () {
          final json = {
            'data': [tPessoaDocumentoJson],
            'pagination': 'paginacao_invalida',
          };

          expect(
            () => PessoaDocumentoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination contiver campo com tipo inválido',
        () {
          final json = {
            'data': [tPessoaDocumentoJson],
            'pagination': {
              'current_page': '1', 
              'per_page': 10,
              'total_items': 50,
              'total_pages': 5,
            },
          };

          expect(
            () => PessoaDocumentoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });
  });
}