// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final userController = Injector.get<AuthController>();
  final localStorageService = Injector.get<LocalStorageService>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await userController.load();

    if (userController.isTokenValid) {
      debugPrint('Token Válido: ${userController.userViewmodel.token}');
    } else {
      debugPrint('Token Inválido');
      context.go('/login');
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
              ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Builder(
                  builder: (context) {
                    if (userController.isServerError) {
                      return BannerDefault(
                        image: ImageConstant.serverError,
                        text: TextConstant.serverError,
                      );
                    }
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: SizeToken.xxl,
                      children: [
                        Image.asset(ImageConstant.logoSplash, width: 200),
                        CircularProgressIndicator(),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
