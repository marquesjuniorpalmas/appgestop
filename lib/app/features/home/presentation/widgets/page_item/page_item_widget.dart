// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class PageItemWidget extends StatelessWidget {
  final int totalPages;
  final int currentPage;
  final void Function(int page) onPressed;
  const PageItemWidget({
    super.key,
    required this.totalPages,
    required this.currentPage,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (totalPages > 1) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: SizeToken.xs),
            child: DividerDefault(height: 0.3),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: SizeToken.md,
              horizontal: SizeToken.lg,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(totalPages, (index) {
                  final pageNumber = index + 1;
                  final isSelected = pageNumber == currentPage;

                  return ButtonPage(
                    pageNumber: pageNumber,
                    isSelected: isSelected,
                    onPressed: () {
                      if (!isSelected) {
                        onPressed(pageNumber);
                      }
                    },
                  );
                }),
              ),
            ),
          ),
        ],
      );
    }
    return SizedBox.shrink();
  }
}
