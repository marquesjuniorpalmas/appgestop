import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/contrato/contrato_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_all_contracts_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class ContractPage extends StatefulWidget {
  const ContractPage({super.key});

  @override
  State<ContractPage> createState() => _ContractPageState();
}

class _ContractPageState extends State<ContractPage> {
  final contratoController = Injector.get<ContratoController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await contratoController.listAllMe();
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
                            TextHeadlineH2(text: TextConstant.myContracts),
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
              child: ListAllContractsWidgets(),
            ),
          ],
        ),
      ),
    );
  }
}
