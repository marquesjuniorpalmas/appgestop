import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';
import 'package:gestop/app/features/home/domain/repository/notificacao_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/notificacao/notificacao_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class NotificacaoRepositoryMock extends Mock
    implements NotificacaoRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

void main() {
  late NotificacaoRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late NotificacaoViewmodel viewmodel;

  setUp(() {
    repositoryMock = NotificacaoRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = NotificacaoViewmodel(
      notificacaoRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('NotificacaoViewmodel', () {
    group('listMe', () {
      test(
        'deve listar notificações com sucesso',
        () async {
          final notifications = [
            const NotificacaoEntity(
              id: 1,
              subject: 'Título',
              message: 'Mensagem',
              dtMessage: '14:50 15/06/2026',
              actionUrl: '/rota',
              checked: 'N',
            ),
          ];

          when(
            () => repositoryMock.listMe(),
          ).thenAnswer(
            (_) async => Success(notifications),
          );

          await viewmodel.listMe();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.notifications, isNotNull);
          expect(viewmodel.notifications!.length, 1);

          verify(
            () => repositoryMock.listMe(),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro quando listMe retornar RestException',
        () async {
          when(
            () => repositoryMock.listMe(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorNofticationListMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listMe();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorNofticationListMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando listMe falhar',
        () async {
          when(
            () => repositoryMock.listMe(),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listMe();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('markAsRead', () {
      test(
        'deve marcar notificação como lida com sucesso',
        () async {
          const notification = NotificacaoEntity(
            id: 1,
            subject: 'Título',
            message: 'Mensagem',
            dtMessage: '14:50 15/06/2026',
            actionUrl: '/rota',
            checked: 'Y',
          );

          when(
            () => repositoryMock.markAsRead(1),
          ).thenAnswer(
            (_) async => Success(notification),
          );

          await viewmodel.markAsRead(1);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);

          verify(
            () => repositoryMock.markAsRead(1),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro quando markAsRead retornar RestException',
        () async {
          when(
            () => repositoryMock.markAsRead(1),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorNofticationUpdateMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.markAsRead(1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorNofticationUpdateMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando markAsRead falhar',
        () async {
          when(
            () => repositoryMock.markAsRead(1),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.markAsRead(1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('markAllAsRead', () {
      test(
        'deve marcar todas notificações como lidas com sucesso',
        () async {
          final notifications = [
            const NotificacaoEntity(
              id: 1,
              subject: 'Título',
              message: 'Mensagem',
              dtMessage: '14:50 15/06/2026',
              actionUrl: '/rota',
              checked: 'Y',
            ),
          ];

          when(
            () => repositoryMock.markAllAsRead(),
          ).thenAnswer(
            (_) async => Success(notifications),
          );

          await viewmodel.markAllAsRead();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.notifications, isNotNull);
          expect(viewmodel.notifications!.length, 1);

          verify(
            () => repositoryMock.markAllAsRead(),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro quando markAllAsRead retornar RestException',
        () async {
          when(
            () => repositoryMock.markAllAsRead(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorNofticationUpdateMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.markAllAsRead();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorNofticationUpdateMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando markAllAsRead falhar',
        () async {
          when(
            () => repositoryMock.markAllAsRead(),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.markAllAsRead();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });
  });
}