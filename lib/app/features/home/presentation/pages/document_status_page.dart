import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_all_status_documents_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class DocumentStatusPage extends StatefulWidget {
  const DocumentStatusPage({super.key});

  @override
  State<DocumentStatusPage> createState() => _DocumentStatusPageState();
}

class _DocumentStatusPageState extends State<DocumentStatusPage> {
  final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await pessoaDocumentoController.listMe();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => await init(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: SizeToken.md),
                ContentDefault(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButtonLargeDark(
                            onTap: () => context.pop(),
                            icon: IconConstant.arrowLeft,
                          ),
                          const SizedBox(width: SizeToken.sm),
                          TextHeadlineH2(text: TextConstant.statusSendDocuments),
                        ],
                      ),
                    ],
                  ),
                ),

                Observer(
                  builder: (_) {
                    final isLoading = pessoaDocumentoController.isLoading;

                    if (isLoading) {
                      final screenHeight = MediaQuery.of(context).size.height;
                      final headerPadding = MediaQuery.of(context).padding.top;

                      return SizedBox(
                        height: screenHeight - headerPadding - 120,
                        child: ListAllStatusDocumentsWidget(),
                      );
                    }

                    return Padding(
                      padding: const EdgeInsets.only(top: SizeToken.lg),
                      child: ListAllStatusDocumentsWidget(),
                    );
                  },
                ),

                const SizedBox(height: SizeToken.md),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
