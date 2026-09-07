import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/pessoa_model.dart';

void main() {
  group('PessoaModel', () {
    group('fromJson', () {
      test(
        'deve criar PessoaModel corretamente quando json contiver cartao_tvde_imagem válido',
        () {
          final json = {
            'cartao_tvde_imagem': 'app/output/2/condutor/10646/cartao.png',
          };

          final result = PessoaModel.fromJson(json);

          expect(
            result.cartaoTvdeImagem,
            'app/output/2/condutor/10646/cartao.png',
          );
        },
      );

      test(
        'deve criar PessoaModel corretamente quando cartao_tvde_imagem for nulo',
        () {
          final json = {
            'cartao_tvde_imagem': null,
          };

          final result = PessoaModel.fromJson(json);

          expect(result.cartaoTvdeImagem, isNull);
        },
      );

      test(
        'deve criar PessoaModel corretamente quando o json estiver vazio',
        () {
          final json = <String, dynamic>{};

          final result = PessoaModel.fromJson(json);

          expect(result.cartaoTvdeImagem, isNull);
        },
      );

      test(
        'deve lançar TypeError quando cartao_tvde_imagem não for String',
        () {
          final json = {
            'cartao_tvde_imagem': 12345,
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
        'deve converter PessoaModel com cartaoTvdeImagem preenchido para Map<String, dynamic>',
        () {
          const model = PessoaModel(
            cartaoTvdeImagem: 'app/output/2/condutor/10646/cartao.png',
          );

          final result = model.toJson();

          expect(result, {
            'cartao_tvde_imagem': 'app/output/2/condutor/10646/cartao.png',
          });
        },
      );

      test(
        'deve converter PessoaModel com cartaoTvdeImagem nulo para Map<String, dynamic>',
        () {
          const model = PessoaModel(cartaoTvdeImagem: null);

          final result = model.toJson();

          expect(result, {
            'cartao_tvde_imagem': isNull,
          });
        },
      );
    });
  });
}