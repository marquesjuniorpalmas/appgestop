import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/services/notification/notification_service.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/controllers/notificacao/notificacao_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_all_notification_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final authController = Injector.get<AuthController>();
  final notificacaoController = Injector.get<NotificacaoController>();
  final notificationService = Injector.get<NotificationService>();
  final userController = Injector.get<UserController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await authController.load();
    if (authController.isTokenValid) {
      if (userController.user == null) {
        await userController.details();
      }
      await userController.syncPlayerIdByNotification();
      if (notificacaoController.notifications == null) {
        await notificacaoController.listMe(
          page: notificacaoController.currentPage,
        );
      }
    } else {
      final router = GoRouter.of(context);
      router.go('/login');
      await userController.clean();
      await authController.logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => await init(),
        child: LayoutBuilder(
          builder: (context, constraints) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Column(
                children: [
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: Column(
                      children: [
                        Observer(
                          builder: (context) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    IconButtonLargeDark(
                                      onTap: () {
                                        context.go('/home');
                                      },
                                      icon: IconConstant.arrowLeft,
                                    ),
                                    const SizedBox(width: SizeToken.sm),
                                    TextHeadlineH2(
                                      text: TextConstant.myNotifications,
                                    ),
                                  ],
                                ),

                                notificacaoController.lengthNotChecked > 0
                                    ? IconButtonLargeInfo(
                                        onTap: () async {
                                          await notificacaoController
                                              .markAllAsRead();
                                        },
                                        icon: IconConstant.notificationsUnread,
                                        backgroundColor: ColorToken.semiInfo,
                                      )
                                    : IconButtonLargeDark(
                                        onTap: () {},
                                        icon: IconConstant.notifications,
                                      ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: SizeToken.lg),
                    child: Observer(
                      builder: (context) {
                        return ListAllNotificationWidget();
                      }
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
