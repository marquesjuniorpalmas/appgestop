import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/pessoa_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late PessoaRepositoryImpl repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = PessoaRepositoryImpl(
      clientService: clientService,
    );
  });

  group('showTvdeCard', () {
    test(
      'deve retornar Success quando obter cartão TVDE com sucesso',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': {
                'cartao_tvde_imagem': 'app/output/2/condutor/10646/tvde_card.png',
              },
            },
          ),
        );

        final result = await repository.showTvdeCard();

        expect(result.isSuccess(), isTrue);

        final pessoa = result.getOrNull();

        expect(pessoa, isNotNull);
        expect(pessoa, isA<PessoaEntity>());
        expect(
          pessoa!.cartaoTvdeImagem,
          'app/output/2/condutor/10646/tvde_card.png',
        );

        verify(
          () => clientService.get(
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Success com imagem nula quando não houver cartão cadastrado',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': {
                'cartao_tvde_imagem': null,
              },
            },
          ),
        );

        final result = await repository.showTvdeCard();

        expect(result.isSuccess(), isTrue);

        final pessoa = result.getOrNull();

        expect(pessoa, isNotNull);
        expect(pessoa!.cartaoTvdeImagem, isNull);

        verify(
          () => clientService.get(
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro de requisição com DioException',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 400,
            ),
          ),
        );

        final result = await repository.showTvdeCard();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 400);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.showTvdeCard();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.showTvdeCard();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(
          error.message,
          TextConstant.errorServerMessage,
        );
      },
    );
  });
}