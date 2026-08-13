import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class SearchSuggestedKeywordsWidget extends StatelessWidget {
  final List<String> suggestedKeywords;
  final Function(String) onKeywordSelected;

  const SearchSuggestedKeywordsWidget({
    super.key,
    required this.suggestedKeywords,
    required this.onKeywordSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: Consts.kPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppGap.h20,
          Text(
            'كلمات شائعة:',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 16),
          ),
          AppGap.h16,
          Wrap(
            spacing: 10.rW,
            runSpacing: 10.rH,
            children: suggestedKeywords.map((keyword) {
              return ActionChip(
                backgroundColor: colorScheme.surfaceContainerHighest,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.rW),
                ),
                side: BorderSide.none,
                label: Text(keyword),
                onPressed: () => onKeywordSelected(keyword),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
