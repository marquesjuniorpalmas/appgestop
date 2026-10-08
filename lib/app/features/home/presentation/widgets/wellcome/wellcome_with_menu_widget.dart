import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/utils/extensions/extension_text.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_quick_card_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class WellcomeWithMenuWidget extends StatelessWidget {
  WellcomeWithMenuWidget({super.key});
  final userController = Injector.get<UserController>();
  final tipoDocumetoController = Injector.get<TipoDocumentoController>();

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
        Observer(
          builder: (context) {
            if (tipoDocumetoController.isLoading) {
              return const SizedBox(
                height: 60,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (tipoDocumetoController.isServerError ||
                tipoDocumetoController.generalDocumentType == null) {
              return const SizedBox.shrink();
            }
            if (tipoDocumetoController.generalDocumentType!.pending < 1 &&
                tipoDocumetoController.generalDocumentType!.expired < 1) {
              return ContentDefault(
                child: ListTileQuickShortcutsCardStatus(
                  onTap: () => context.push('/document'),
                  title: TextConstant.youHaveNotPendingTitle,
                  subtitle: TextConstant.pendingDescription,
                  leadingIcon: IconConstant.verifieldUser,
                  isSuccessful: true,
                ),
              );
            }
            return ContentDefault(
              child: ListTileQuickShortcutsCardStatus(
                onTap: () => context.push('/document'),
                title: TextConstant.youHavePendingTitle,
                subtitle: TextConstant.pendingDescription,
                leadingIcon: IconConstant.privacyTip,
                isSuccessful: false,
              ),
            );
          },
        ),

        const Padding(
          padding: EdgeInsets.only(top: SizeToken.lg, bottom: SizeToken.xs),
          child: DividerDefault(),
        ),
        ContentDefault(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButtonIconLargeInfo(
                text: TextConstant.household,
                icon: IconConstant.locationOnSolid,
              ),
              TextBodyB1Dark(text: TextConstant.addressApp),
            ],
          ),
        ),
        SizedBox(height: 120),
      ],
    );
  }
}
