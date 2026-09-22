import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/pessoa_model.dart';

void main() {
  group('PessoaModel', () {
    group('fromJson', () {
      test(
        'deve criar PessoaModel corretamente quando todos os campos estiverem preenchidos',
        () {
          final json = {
            'id': 1,
            'nome': 'João',
            'sobrenome': 'Silva',
            'telemovel': '912345678',
            'email': 'joao@email.com',
            'cartao_tvde_imagem': 'app/output/2/condutor/10646/cartao.png',
            'gestor': 'Gestor A',
            'gestor_frota': 'Frota A',
            'porcentagem': '50%',
            'split_favorecido': 'Banco',
            'split_pagamento': 'Pix',
            'split_tipo': 'Parcial',
            'split_valor': '100',
          };

          final result = PessoaModel.fromJson(json);

          expect(result.id, 1);
          expect(result.nome, 'João');
          expect(result.sobrenome, 'Silva');
          expect(result.telemovel, '912345678');
          expect(result.email, 'joao@email.com');
          expect(result.cartaoTvdeImagem, 'app/output/2/condutor/10646/cartao.png');
          expect(result.gestor, 'Gestor A');
          expect(result.gestorFrota, 'Frota A');
          expect(result.porcentagem, '50%');
          expect(result.splitFavorecido, 'Banco');
          expect(result.splitPagamento, 'Pix');
          expect(result.splitTipo, 'Parcial');
          expect(result.splitValor, '100');
        },
      );

      test(
        'deve aplicar TextConstant.unavailable quando campos opcionais de texto forem nulos no json',
        () {
          final json = <String, dynamic>{
            'id': null,
            'nome': null,
            'sobrenome': null,
            'telemovel': null,
            'email': null,
            'cartao_tvde_imagem': null,
            'gestor': null,
            'gestor_frota': null,
            'porcentagem': null,
            'split_favorecido': null,
            'split_pagamento': null,
            'split_tipo': null,
            'split_valor': null,
          };

          final result = PessoaModel.fromJson(json);

          expect(result.id, isNull);
          expect(result.nome, isNull);
          expect(result.sobrenome, isNull);
          expect(result.telemovel, isNull);
          expect(result.email, isNull);
          expect(result.cartaoTvdeImagem, isNull);
          expect(result.gestor, TextConstant.unavailable);
          expect(result.gestorFrota, TextConstant.unavailable);
          expect(result.porcentagem, TextConstant.unavailable);
          expect(result.splitFavorecido, TextConstant.unavailable);
          expect(result.splitPagamento, TextConstant.unavailable);
          expect(result.splitTipo, TextConstant.unavailable);
          expect(result.splitValor, TextConstant.unavailable);
        },
      );

      test(
        'deve aplicar TextConstant.unavailable quando campos opcionais de texto estiverem ausentes no json',
        () {
          final json = <String, dynamic>{};

          final result = PessoaModel.fromJson(json);

          expect(result.id, isNull);
          expect(result.nome, isNull);
          expect(result.gestor, TextConstant.unavailable);
          expect(result.gestorFrota, TextConstant.unavailable);
          expect(result.porcentagem, TextConstant.unavailable);
          expect(result.splitFavorecido, TextConstant.unavailable);
          expect(result.splitPagamento, TextConstant.unavailable);
          expect(result.splitTipo, TextConstant.unavailable);
          expect(result.splitValor, TextConstant.unavailable);
        },
      );

      test(
        'deve lançar TypeError quando o tipo de um campo for incompatível (ex: id como String)',
        () {
          final json = {
            'id': '123', // Esperado int?
          };

          expect(
            () => PessoaModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter PessoaModel para Map<String, dynamic> corretamente',
        () {
          const model = PessoaModel(
            id: 1,
            nome: 'João',
            sobrenome: 'Silva',
            telemovel: '912345678',
            email: 'joao@email.com',
            cartaoTvdeImagem: 'app/output/2/condutor/10646/cartao.png',
            gestor: 'Gestor A',
            gestorFrota: 'Frota A',
            porcentagem: '50%',
            splitFavorecido: 'Banco',
            splitPagamento: 'Pix',
            splitTipo: 'Parcial',
            splitValor: '100',
          );

          final result = model.toJson();

          expect(result, {
            'id': 1,
            'nome': 'João',
            'sobrenome': 'Silva',
            'telemovel': '912345678',
            'email': 'joao@email.com',
            'cartao_tvde_imagem': 'app/output/2/condutor/10646/cartao.png',
            'gestor': 'Gestor A',
            'gestor_frota': 'Frota A',
            'porcentagem': '50%',
            'split_favorecido': 'Banco',
            'split_pagamento': 'Pix',
            'split_tipo': 'Parcial',
            'split_valor': '100',
          });
        },
      );
    });
  });
}