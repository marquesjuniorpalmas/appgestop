import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/utils/extensions/extension_text.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_quick_card_widget.dart';
import 'package:uikit/uikit.dart';

class WellcomeWithMenuWidget extends StatelessWidget {
  WellcomeWithMenuWidget({super.key});
  final userController = Injector.get<UserController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Observer(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.only(
                left: SizeToken.lg,
                right: SizeToken.lg,
                top: SizeToken.lg,
                bottom: SizeToken.md,
              ),
              child: TextHeadlineH1Dark(
                textAlign: TextAlign.center,
                text: userController.isLoading
                    ? TextConstant.loading
                    : userController.user?.name != null
                    ? TextConstant.wellcomeUser(
                        userController.user!.name.split(' ').first.capitalize(),
                      )
                    : TextConstant.goLoging,
              ),
            );
          },
        ),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 300),
          child: TextLabelL3SemiDark(
            text: TextConstant.subtitleWellcome,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            top: SizeToken.lg,
            bottom: SizeToken.xs,
          ),
          child: DividerDefault(),
        ),
        ListQuickCardWidget(),
        Padding(
          padding: const EdgeInsets.only(
            top: SizeToken.md,
            bottom: SizeToken.lg,
          ),
          child: DividerDefault(),
        ),
        ContentDefault(
          child: ListTileQuickShortcutsCardStatus(
            title: TextConstant.youHaveNotPendingTitle,
            subtitle: TextConstant.pendingDescription,
            leadingIcon: IconConstant.verifieldUser,
            isSuccessful: true,
          ),
        ),
        SizedBox(height: 120),
      ],
    );
  }
}
