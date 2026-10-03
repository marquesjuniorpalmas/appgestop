import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_geral_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
import 'package:gestop/app/features/home/domain/repository/notificacao_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/notificacao/notificacao_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class NotificacaoRepositoryMock extends Mock
    implements NotificacaoRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

class NotificacaoEntityMock extends Mock implements NotificacaoEntity {}

class NotificacaoGeralEntityMock extends Mock
    implements NotificacaoGeralEntity {}

class PaginacaoEntityMock extends Mock implements PaginacaoEntity {}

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
      final tNotificacoesList = [NotificacaoEntityMock()];
      late NotificacaoGeralEntityMock tGeralEntityMock;
      late PaginacaoEntityMock tPaginacaoMock;

      setUp(() {
        tGeralEntityMock = NotificacaoGeralEntityMock();
        tPaginacaoMock = PaginacaoEntityMock();

        when(() => tGeralEntityMock.data).thenReturn(tNotificacoesList);
        when(() => tGeralEntityMock.pagination).thenReturn(tPaginacaoMock);
        when(() => tPaginacaoMock.currentPage).thenReturn(1);
        when(() => tPaginacaoMock.totalPages).thenReturn(3);
      });

      test(
        'deve atualizar notifications, currentPage, totalPages, definir serverError como false e desligar isLoading ao listar com sucesso',
        () async {
          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Success(tGeralEntityMock));

          final future = viewmodel.listMe(page: 1);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.notifications, equals(tNotificacoesList));
          expect(viewmodel.currentPage, equals(1));
          expect(viewmodel.totalPages, equals(3));

          verify(() => repositoryMock.listMe(page: 1)).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve usar valores padrao para currentPage e totalPages quando pagination for nulo no resultado',
        () async {
          when(() => tGeralEntityMock.pagination).thenReturn(null);
          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Success(tGeralEntityMock));

          await viewmodel.listMe(page: 2);

          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.notifications, equals(tNotificacoesList));
          expect(viewmodel.currentPage, equals(2));
          expect(viewmodel.totalPages, equals(1));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha com RestException',
        () async {
          final tException = RestException(
            message: 'Erro ao carregar notificações',
            statusCode: 400,
          );

          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Failure(tException));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.listMe(page: 1);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.notifications, isNull);

          verify(() => repositoryMock.listMe(page: 1)).called(1);
          verify(
            () => messageMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando listMe falhar com excecao nao mapeada',
        () async {
          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Failure(Exception()));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          await viewmodel.listMe(page: 1);

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('markAsRead', () {
      const tNotificationId = 1;

      test(
        'deve atualizar notificacao especifica para lida (checked = Y), definir serverError como false e desligar isLoading com sucesso',
        () async {
          const notificationInitial = NotificacaoEntity(
            id: tNotificationId,
            subject: 'Título',
            message: 'Mensagem',
            dtMessage: '14:50 15/06/2026',
            actionUrl: '/rota',
            checked: 'N',
          );

          viewmodel.notifications = [notificationInitial];

          when(() => repositoryMock.markAsRead(tNotificationId))
              .thenAnswer((_) async => const Success(notificationInitial));

          final future = viewmodel.markAsRead(tNotificationId);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.notifications?.first.checked, equals('Y'));

          verify(() => repositoryMock.markAsRead(tNotificationId)).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha com RestException',
        () async {
          final tException = RestException(
            message: 'Erro ao marcar notificação como lida',
            statusCode: 422,
          );

          when(() => repositoryMock.markAsRead(tNotificationId))
              .thenAnswer((_) async => Failure(tException));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.markAsRead(tNotificationId);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);

          verify(() => repositoryMock.markAsRead(tNotificationId)).called(1);
          verify(
            () => messageMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando markAsRead falhar com excecao nao mapeada',
        () async {
          when(() => repositoryMock.markAsRead(tNotificationId))
              .thenAnswer((_) async => Failure(Exception()));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          await viewmodel.markAsRead(tNotificationId);

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('markAllAsRead', () {
      final tNotificacoesList = [NotificacaoEntityMock()];
      late NotificacaoGeralEntityMock tGeralEntityMock;
      late PaginacaoEntityMock tPaginacaoMock;

      setUp(() {
        tGeralEntityMock = NotificacaoGeralEntityMock();
        tPaginacaoMock = PaginacaoEntityMock();

        when(() => tGeralEntityMock.data).thenReturn(tNotificacoesList);
        when(() => tGeralEntityMock.pagination).thenReturn(tPaginacaoMock);
        when(() => tPaginacaoMock.currentPage).thenReturn(1);
        when(() => tPaginacaoMock.totalPages).thenReturn(1);
      });

      test(
        'deve atualizar notifications, currentPage, totalPages, definir serverError como false e desligar isLoading ao marcar todas como lidas com sucesso',
        () async {
          when(() => repositoryMock.markAllAsRead(page: any(named: 'page')))
              .thenAnswer((_) async => Success(tGeralEntityMock));

          final future = viewmodel.markAllAsRead(page: 1);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.notifications, equals(tNotificacoesList));
          expect(viewmodel.currentPage, equals(1));
          expect(viewmodel.totalPages, equals(1));

          verify(() => repositoryMock.markAllAsRead(page: 1)).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha com RestException',
        () async {
          final tException = RestException(
            message: 'Erro ao marcar todas notificações como lidas',
            statusCode: 400,
          );

          when(() => repositoryMock.markAllAsRead(page: any(named: 'page')))
              .thenAnswer((_) async => Failure(tException));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.markAllAsRead(page: 1);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);

          verify(() => repositoryMock.markAllAsRead(page: 1)).called(1);
          verify(
            () => messageMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando markAllAsRead falhar com excecao nao mapeada',
        () async {
          when(() => repositoryMock.markAllAsRead(page: any(named: 'page')))
              .thenAnswer((_) async => Failure(Exception()));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          await viewmodel.markAllAsRead(page: 1);

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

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