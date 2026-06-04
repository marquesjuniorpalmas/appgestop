import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/auth_mapper.dart';
import 'package:gestop/app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late AuthRepository repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = AuthRepositoryImpl(clientService: clientService);
  });

  group('AuthRepositoryImpl', () {
    group('login', () {
      late AuthLoginParam input;

      setUp(() {
        input = AuthLoginParam(
          email: EmailValueObject('test@email.com'),
          senha: '123456',
        );
      });

      test(
        'deve retornar Success<String> quando login for realizado com sucesso',
        () async {
          when(() => clientService.post(any(), any())).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: {'token': 'abc123'},
            ),
          );

          final result = await repository.login(input);

          expect(result.isSuccess(), isTrue);
          expect(result.getOrNull(), 'abc123');

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );

      test(
        'deve retornar Failure<RestException> quando ocorrer DioException',
        () async {
          when(() => clientService.post(any(), any())).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 500,
              ),
            ),
          );

          final result = await repository.login(input);

          expect(result.isError(), isTrue);
          expect(result.exceptionOrNull(), isA<RestException>());

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.post(any(), any()),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.login(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );
    });

    group('logout', () {
      test(
        'deve retornar Success<Unit> quando logout for realizado com sucesso',
        () async {
          when(
            () => clientService.post(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(requestOptions: RequestOptions(path: '')),
          );

          final result = await repository.logout();

          expect(result.isSuccess(), isTrue);
          expect(result.getOrNull(), unit);

          verify(
            () => clientService.post(any(), null, requiresAuth: true),
          ).called(1);
        },
      );

      test(
        'deve retornar Failure<RestException> quando ocorrer DioException',
        () async {
          when(
            () => clientService.post(
              any(),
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

          final result = await repository.logout();

          expect(result.isError(), isTrue);
          expect(result.exceptionOrNull(), isA<RestException>());

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 401);

          verify(
            () => clientService.post(any(), null, requiresAuth: true),
          ).called(1);
        },
      );

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.post(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.logout();

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);

          verify(
            () => clientService.post(any(), null, requiresAuth: true),
          ).called(1);
        },
      );
    });
  });
}
