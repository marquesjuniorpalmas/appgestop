import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/mappers/pessoa_documento_mapper.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';

void main() {
  group('PessoaDocumentoRegisterMapper', () {
    test('deve converter PessoaDocumentoRegisterParam para Map', () {
      final file = File('/tmp/documento.pdf');

      final param = PessoaDocumentoRegisterParam(
        tipoDocumento: 'CNH - Frente',
        documento: file,
        observacao: 'Documento principal',
      );

      expect(param.toMap(), {
        'tipo_documento': 'CNH - Frente',
        'observacao': 'Documento principal',
        'documento': file,
      });
    });

    test('deve preservar observacao nula', () {
      final file = File('/tmp/documento.pdf');

      final param = PessoaDocumentoRegisterParam(
        tipoDocumento: 'CNH - Frente',
        documento: file,
      );

      expect(param.toMap(), {
        'tipo_documento': 'CNH - Frente',
        'observacao': null,
        'documento': file,
      });
    });

    test('deve preservar observacao vazia', () {
      final file = File('/tmp/documento.pdf');

      final param = PessoaDocumentoRegisterParam(
        tipoDocumento: 'CNH - Frente',
        documento: file,
        observacao: '',
      );

      expect(param.toMap(), {
        'tipo_documento': 'CNH - Frente',
        'observacao': '',
        'documento': file,
      });
    });

    test('deve preservar diferentes ids de documento', () {
      final file = File('/tmp/documento.pdf');

      final param = PessoaDocumentoRegisterParam(
        tipoDocumento: 'CNH - Frente',
        documento: file,
        observacao: 'Teste',
      );

      expect(param.toMap(), {
        'tipo_documento': 'CNH - Frente',
        'observacao': 'Teste',
        'documento': file,
      });
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = PessoaDocumentoRegisterParam(
        tipoDocumento: 'CNH - Frente',
        documento: File('/tmp/documento.pdf'),
        observacao: 'Teste',
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });

    test('deve manter a mesma instancia do arquivo', () {
      final file = File('/tmp/documento.pdf');

      final param = PessoaDocumentoRegisterParam(
        tipoDocumento: '1',
        documento: file,
        observacao: 'Teste',
      );

      final result = param.toMap();

      expect(identical(result['documento'], file), isTrue);
    });
  });
}