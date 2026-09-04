import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/data/repositories/system_unit_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:gestop/app/features/auth/domain/repositories/system_unit_repository.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late SystemUnitRepository repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = SystemUnitRepositoryImpl(clientService: clientService);
  });

  group('SystemUnitRepositoryImpl', () {
    group('listAll', () {
      final tSystemUnitListJson = {
        'data': [
          {'id': 1, 'name': 'Unidade Central'},
          {'id': 2, 'name': 'Unidade Filial'},
        ]
      };

      test(
        'deve retornar Success<List<SystemUnitEntity>> quando a listagem for realizada com sucesso',
        () async {
          when(() => clientService.get(any())).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: tSystemUnitListJson,
            ),
          );

          final result = await repository.listAll();

          expect(result.isSuccess(), isTrue);

          final list = result.getOrNull();
          expect(list, isA<List<SystemUnitEntity>>());
          expect(list?.length, 2);
          expect(list?.first.id, 1);
          expect(list?.first.name, 'Unidade Central');

          verify(() => clientService.get(any())).called(1);
        },
      );

      test(
        'deve retornar Success com lista vazia quando a API retornar data como lista vazia',
        () async {
          when(() => clientService.get(any())).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: {'data': []},
            ),
          );

          final result = await repository.listAll();

          expect(result.isSuccess(), isTrue);

          final list = result.getOrNull();
          expect(list, isEmpty);

          verify(() => clientService.get(any())).called(1);
        },
      );

     test('deve retornar Failure com status 401', () async {
        when(() => clientService.get(any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.listAll();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
        expect(error.message, isNull);

        verify(() => clientService.get(any())).called(1);
      });

      test('deve retornar Failure com status 403', () async {
        when(() => clientService.get(any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.listAll();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);

        verify(() => clientService.get(any())).called(1);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
        () async {
          when(() => clientService.get(any())).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.listAll();

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorSystemUnitListMessage);

          verify(() => clientService.get(any())).called(1);
        },
      );

      test('deve retornar Failure com status 500', () async {
        when(() => clientService.get(any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.listAll();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);

        verify(() => clientService.get(any())).called(1);
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.get(any()),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.listAll();

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);

          verify(() => clientService.get(any())).called(1);
        },
      );
    });
  });
}