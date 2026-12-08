import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/navigator/navigator_global.dart';

class AbastecimentoMessageHelper {
  static Future<void> showError(String message) {
    return _show(
      title: 'Não foi possível concluir',
      message: message,
      isError: true,
    );
  }

  static Future<void> showSuccess(String title, String message) {
    return _show(
      title: title,
      message: message,
      isError: false,
    );
  }

  static Future<void> _show({
    required String title,
    required String message,
    required bool isError,
  }) async {
    final context = NavigatorGlobal.navigatorKey.currentContext;
    if (context == null || !context.mounted) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        final maxHeight = MediaQuery.of(dialogContext).size.height * 0.55;
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          contentPadding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          actionsPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                isError ? Icons.error_outline : Icons.check_circle_outline,
                color: isError ? Colors.red.shade700 : Colors.green.shade700,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(dialogContext).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ],
          ),
          content: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: SingleChildScrollView(
              child: SelectableText(
                message,
                style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(
                      height: 1.35,
                    ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Entendi'),
            ),
          ],
        );
      },
    );
  }
}
