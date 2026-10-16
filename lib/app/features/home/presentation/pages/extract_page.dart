import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/acerto/extrato/extrato_acerto_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_all_extracts_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class ExtractPage extends StatefulWidget {
  const ExtractPage({super.key});

  @override
  State<ExtractPage> createState() => _ExtractPageState();
}

class _ExtractPageState extends State<ExtractPage> {
  final extractController = Injector.get<ExtratoAcertoController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await extractController.listAllMe();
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
                              onTap: () => context.push('/home'),
                              icon: IconConstant.arrowLeft,
                            ),
                            const SizedBox(width: SizeToken.sm),
                            TextHeadlineH2(text: TextConstant.myExtracts),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: SizeToken.md),
                ],
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: true,
              child: ListAllExtractsWidgets(),
            ),
          ],
        ),
      ),
    );
  }
}
