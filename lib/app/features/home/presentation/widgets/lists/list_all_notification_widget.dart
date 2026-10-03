import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/controllers/notificacao/notificacao_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/page_item/page_item_widget.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ListAllNotificationWidget extends StatelessWidget {
  ListAllNotificationWidget({super.key});

  final notificationController = Injector.get<NotificacaoController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (notificationController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (notificationController.isServerError) {
          return BannerDefault(
            image: ImageConstant.serverError,
            text: TextConstant.serverError,
          );
        }

        final notifications = notificationController.notifications;

        if (notifications == null || notifications.isEmpty) {
          return BannerDefault(
            image: ImageConstant.empty,
            text: TextConstant.emptyNofification,
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: List.generate(notifications.length, (index) {
                  final item = notifications[index];
              
                  return Column(
                    children: [
                      const DividerDefault(height: 0,),
                      InkWell(
                        onTap: item.checked == 'N'
                            ? () async {
                                await notificationController.markAsRead(item.id);
                                if (item.actionUrl != null) {
                                  launchUrlString(item.actionUrl.toString());
                                }
                              }
                            : () => item.actionUrl != null
                                  ? launchUrlString(item.actionUrl.toString())
                                  : null,
                        child: ContentDefault(
                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(vertical: SizeToken.xs),
                            title: TextLabelL4Dark(text: item.subject),
                            subtitle: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextBodyB2Dark(text: item.message),
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: TextBodyB2SemiDark(
                                    text: DataTimeMask.formatted(
                                      item.dtMessage.toString(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            leading: item.checked == 'N'
                                ? IconButtonLargeInfo(
                                    onTap: () {},
                                    icon: IconConstant.notificationsActive,
                                    backgroundColor: ColorToken.semiInfo,
                                  )
                                : IconButtonLargeDark(
                                    onTap: () {},
                                    icon: IconConstant.notifications,
                                  ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
              PageItemWidget(
                totalPages: notificationController.totalPages,
                currentPage: notificationController.currentPage,
                onPressed: notificationController.changePage,
              ),
            ],
          ),
        );
      },
    );
  }
}
