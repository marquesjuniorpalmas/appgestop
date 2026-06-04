import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/user_mapper.dart';
import 'package:gestop/app/features/auth/data/repositories/user_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/user_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late UserRepository repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = UserRepositoryImpl(clientService: clientService);
  });

  group('UserRepositoryImpl', () {
    group('login', () {
      late UserLoginParam input;

      setUp(() {
        input = UserLoginParam(
          email: EmailValueObject('test@email.com'),
          password: '123456',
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
