import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/notificacao/notificacao_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/services/upgrader_version/upgrader_version_service.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/utils/extensions/extension_text.dart';
import 'package:gestop/app/core/utils/platforms/platform_app.dart';
import 'package:gestop/app/features/home/presentation/controller/banner/home_banner_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/carro/carro_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/wellcome/wellcome_with_menu_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final authController = Injector.get<AuthController>();
  final GlobalKey<ScaffoldState> drawerKey = GlobalKey<ScaffoldState>();
  final notificacaoController = Injector.get<NotificacaoController>();
  final userController = Injector.get<UserController>();
  final tipoDocumetoController = Injector.get<TipoDocumentoController>();
  final upgradeVersionService = Injector.get<UpgraderVersionService>();
  final shareService = Injector.get<ShareService>();
  final carController = Injector.get<CarroController>();
  final homeBannerController = Injector.get<HomeBannerController>();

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
      if (userController.hasPlayerId) {
        await notificacaoController.listMe();
      }
    } else {
      final router = GoRouter.of(context);
      router.go('/login');
      await userController.clean();
      await authController.logout();
      if (mounted) {
        context.go('/login');
      }
    }
    await tipoDocumetoController.generalInformations();
    await carController.listAll(perPage: 5);
    await upgradeVersionService.checkVersion();
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> activateNotifications() async {
    await userController.syncPlayerIdByNotification();
    if (userController.hasPlayerId) {
      await notificacaoController.listMe();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isApple = PlatformApp.isApplePlatform(context);
    return UpgradeAlert(
      dialogStyle: isApple
          ? UpgradeDialogStyle.cupertino
          : UpgradeDialogStyle.material,
      upgrader: upgradeVersionService.upgrader,
      child: Scaffold(
        key: drawerKey,
        extendBodyBehindAppBar: false,
        backgroundColor: ColorToken.light,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              SizeToken.lg - 3.5,
              SizeToken.sm,
              SizeToken.lg,
              0,
            ),
            child: AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(3.5),
                child: IconButtonLargeDark(
                  key: const Key('drawerButton'),
                  icon: IconConstant.menu,
                  onTap: () {
                    drawerKey.currentState?.openDrawer();
                  },
                ),
              ),
              centerTitle: false,
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: SizeToken.sm),
                child: InkWell(
                  onTap: () async => {context.go('/home'), await init()},
                  child: TextHeadlineH1Info(text: TextConstant.appName),
                ),
              ),
              actions: [
                Observer(
                  builder: (context) {
                    final pendingCount =
                        tipoDocumetoController.generalDocumentType?.pending ??
                        0;
                    final notCheckedCount =
                        notificacaoController.lengthNotChecked;

                    final double rightPadding = pendingCount > 99
                        ? SizeToken.md
                        : (pendingCount > 9 ? SizeToken.xs : 0);

                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: SizeToken.sm,
                      children: [
                        IconButtonLargeDark(
                          number: notCheckedCount,
                          onTap: () {
                            context.push('/notification');
                          },
                          icon: notCheckedCount > 0
                              ? IconConstant.notificationsActive
                              : IconConstant.notifications,
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: rightPadding),
                          child: IconButtonLargeDark(
                            number: pendingCount,
                            onTap: () {
                              context.push('/document');
                            },
                            icon: IconConstant.add,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        drawer: Observer(
          builder: (context) {
            return DrawerMenu(
              isLoading: userController.isLoading,
              menuOnPressed: () => context.pop(),
              shareAppOnPressed: () async => await shareService.shareTextLink(
                TextConstant.appDownloadsLinks,
              ),
              shareIcon: IconConstant.share,
              shareText: TextConstant.shareApp,
              firstOnPressed: () => {context.go('/home'), context.pop()},
              secoundOnPressed: () {
                context.push('/document');
              },
              thirdOnPressed: () {
                context.push('/notification');
              },
              fourthOnPressed: () async {
                const String urlOriginal =
                    'https://wa.me/+351917086042?text=Olá, Gestop!\n\nEu gostaria de tirar algumas dúvidas. Você poderia me ajudar?';
                if (Platform.isIOS) {
                  final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
                  await launchUrl(iosUri, mode: LaunchMode.externalApplication);
                } else {
                  await launchUrlString(urlOriginal);
                }
              },
              fifthOnPressed: () {
                context.push('/car');
              },
              sixthOnPressed: () {
                context.push('/reservation-car/me');
              },
              sixthIcon: IconConstant.carTag,
              sixthText: TextConstant.myReservations,
              logoutOnPressed: () async {
                final router = GoRouter.of(context);
                router.go('/login');
                await userController.clean();
                await authController.logout();
              },
              nameUser: userController.user?.name ?? '?',
              wellcome: userController.isLoading
                  ? TextConstant.loading
                  : userController.user?.name != null
                  ? TextConstant.wellcomeUser(
                      userController.user!.name.split(' ').first.capitalize(),
                    )
                  : TextConstant.goLoging,
              firstText: TextConstant.home,
              secoundText: TextConstant.sendDocuments,
              thirdText: TextConstant.myNotifications,
              fourthText: TextConstant.help,
              fifthText: TextConstant.carsAvailable,
              logoutText: TextConstant.logout,
              firstIcon: IconConstant.home,
              secoundIcon: IconConstant.editDocument,
              thirdIcon: IconConstant.notifications,
              fourthIcon: IconConstant.whatsapp,
              fifthIcon: IconConstant.trafficJam,
              logoutIcon: IconConstant.logout,
              logo: TextConstant.appName,
              deleteAccountOnPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => Observer(
                    builder: (context) {
                      return ModalSheet(
                        title: TextConstant.deleteMyAccountTitle,
                        description: TextBodyB1SemiDark(
                          text: TextConstant.deleteMyAccountDescription,
                        ),
                        isLoading: authController.isLoading,
                        cancelText: TextConstant.cancel,
                        continueText: TextConstant.confirm,
                        cancelOnTap: () {
                          context.pop();
                        },
                        continueOnTap: () async {
                          try {
                            await authController.deleteAccount();
                            context.go('/login');
                          } catch (e) {
                            context.pop();
                          }
                        },
                      );
                    },
                  ),
                );
              },
              deleteAccountText: TextConstant.deleteMyAccount,
              deleteAccountIcon: IconConstant.delete,
              privacyPolicyOnPressed: () async {
                const String urlOriginal =
                    'https://app.gestop.pt/app/out/politicaprivacidade.html';
                if (Platform.isIOS) {
                  final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
                  await launchUrl(iosUri, mode: LaunchMode.externalApplication);
                } else {
                  await launchUrlString(urlOriginal);
                }
              },
              privacyPolicyText: TextConstant.privacyPolicy,
              privacyPolicyIcon: IconConstant.shieldLocked,
            );
          },
        ),
        body: Observer(
          builder: (context) {
            if (!userController.hasPlayerId) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(SizeToken.lg),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconLargeLigth(
                        icon: IconConstant.notificationsActive,
                        isBackgroundColor: true,
                      ),
                      const SizedBox(height: SizeToken.md),
                      TextLabelL1Dark(
                        text: TextConstant.activateNotificationTitle,
                      ),
                      const SizedBox(height: SizeToken.sm),
                      TextBodyB1SemiDark(
                        text: TextConstant.activateNotificationMessage,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: SizeToken.lg),
                      ButtonSmallDark(text: TextConstant.enableNotifications),
                    ],
                  ),
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async => await init(),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Center(child: WellcomeWithMenuWidget()),
                    ),
                  );
                },
              ),
            );
          },
        ),
        floatingActionButton: Observer(
          builder: (context) {
            if (!userController.hasPlayerId) {
              return const SizedBox.shrink();
            }
            return SizedBox(
              width: 100,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: SizeToken.xxs,
                children: [
                  FloatingActionButton(
                    backgroundColor: ColorToken.success,
                    onPressed: () async {
                      const String urlOriginal =
                          'https://wa.me/+351917086042?text=Olá, Gestop!\n\nEu gostaria de tirar algumas dúvidas. Você poderia me ajudar?';
                      if (Platform.isIOS) {
                        final Uri iosUri = Uri.parse(
                          Uri.encodeFull(urlOriginal),
                        );
                        await launchUrl(
                          iosUri,
                          mode: LaunchMode.externalApplication,
                        );
                      } else {
                        await launchUrlString(urlOriginal);
                      }
                    },
                    elevation: 1,
                    focusColor: ColorToken.dark.withValues(alpha: 0.25),

                    child: IconSuperLargeLight(icon: IconConstant.whatsapp),
                  ),
                  TextLabelL6Success(
                    text: TextConstant.suport,
                    dropShadow: true,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
