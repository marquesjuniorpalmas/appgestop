import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/carro/carro_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_all_cars_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class CarsPage extends StatefulWidget {
  const CarsPage({super.key});

  @override
  State<CarsPage> createState() => _CarsPageState();
}

class _CarsPageState extends State<CarsPage> {
  final carController = Injector.get<CarroController>();
  final userController = Injector.get<UserController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    if (userController.user?.reservaAtiva == null ||
        userController.user?.reservaAtiva == false) {
      await userController.details();
    }
    await carController.listAll(perPage: 5);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => await init(),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: SizeToken.xl3),
                  ContentDefault(
                    child: Observer(
                      builder: (context) {
                        return Row(
                          children: [
                            IconButtonLargeDark(
                              onTap: () => context.pop(),
                              icon: IconConstant.arrowLeft,
                            ),
                            const SizedBox(width: SizeToken.sm),
                            TextHeadlineH2(text: TextConstant.carsForRent),
                          ],
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: SizeToken.md,
                      top: SizeToken.sm,
                    ),
                    child: DividerDefault(),
                  ),
                ],
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: true,
              child: ListAllCarsWidgets(),
            ),
          ],
        ),
      ),
    );
  }
}
