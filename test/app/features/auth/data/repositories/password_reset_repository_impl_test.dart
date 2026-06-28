import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/code_value_object.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/password_reset_mapper.dart';
import 'package:gestop/app/features/auth/data/repositories/password_reset_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/password_reset_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late PasswordResetRepository repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = PasswordResetRepositoryImpl(clientService: clientService);
  });

  group('PasswordResetRepositoryImpl', () {
    group('forgotPassword', () {
      late ForgotPasswordParam input;

      setUp(() {
        input = ForgotPasswordParam(
          email: EmailValueObject('test@email.com'),
        );
      });

      test('deve retornar Success<Unit>', () async {
        when(() => clientService.post(any(), any())).thenAnswer(
          (_) async => Response(requestOptions: RequestOptions(path: '')),
        );

        final result = await repository.forgotPassword(input);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), unit);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com status 401', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.forgotPassword(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
        expect(error.message, TextConstant.errorSessionLoginMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com status 403', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.forgotPassword(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
        () async {
          when(() => clientService.post(any(), any())).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.forgotPassword(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorForgotPassword);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );

      test('deve retornar Failure com status 500', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.forgotPassword(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.post(any(), any()),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.forgotPassword(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );
    });

    group('verifyOtp', () {
      late VerifyEmailParam input;

      setUp(() {
        input = VerifyEmailParam(
          email: EmailValueObject('test@email.com'),
          code: CodeValueObject('123456'),
        );
      });

      test('deve retornar Success<Unit>', () async {
        when(() => clientService.post(any(), any())).thenAnswer(
          (_) async => Response(requestOptions: RequestOptions(path: '')),
        );

        final result = await repository.verifyOtp(input);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), unit);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com status 401', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.verifyOtp(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
        expect(error.message, TextConstant.errorSessionLoginMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com status 403', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.verifyOtp(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
        () async {
          when(() => clientService.post(any(), any())).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.verifyOtp(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorVerifyEmail);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );

      test('deve retornar Failure com status 500', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.verifyOtp(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.post(any(), any()),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.verifyOtp(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );
    });

    group('resetPassword', () {
      late ResetPasswordParam input;

      setUp(() {
        input = ResetPasswordParam(
          email: EmailValueObject('test@email.com'),
          code: CodeValueObject('123456'),
          password: PasswordValueObject('123456'),
          passwordConfirmation: PasswordValueObject('123456'),
        );
      });

      test('deve retornar Success<Unit>', () async {
        when(() => clientService.post(any(), any())).thenAnswer(
          (_) async => Response(requestOptions: RequestOptions(path: '')),
        );

        final result = await repository.resetPassword(input);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), unit);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com status 401', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.resetPassword(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
        expect(error.message, TextConstant.errorSessionLoginMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com status 403', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.resetPassword(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
        () async {
          when(() => clientService.post(any(), any())).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.resetPassword(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorResetPassword);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );

      test('deve retornar Failure com status 500', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.resetPassword(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.post(any(), any()),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.resetPassword(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );
    });
  });
}