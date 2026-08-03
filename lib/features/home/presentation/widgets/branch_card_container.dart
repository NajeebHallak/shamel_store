import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart' show AppTextStyle;
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/home/presentation/widgets/branches_bottom_sheet.dart';
import 'package:flutter/material.dart';

class BranchCardContainer extends StatelessWidget {
  const BranchCardContainer();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: Consts.kPadding,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: Consts.kBorderRadius,
        border: Border.all(
          color: colorScheme.primaryContainer.withValues(alpha: 0.8),
          width: 1.rW,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'فرع الأطرش الأقرب إليك',
                  style: AppTextStyle.textStylelabel(context),
                ),
                AppGap.h4,
                Row(
                  children: [
                    Icon(
                      Icons.storefront,
                      color: colorScheme.primary,
                      size: Consts.kSizedIcon,
                    ),
                    AppGap.w4,
                    Expanded(
                      child: Text(
                        'فرع أطرش الراموسة',
                        style: AppTextStyle.textStyleTitle(context).copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppGap.w8,
          ElevatedButton.icon(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors
                    .transparent, // لكي يظهر شكل الـ BoxDecoration الخاص بنا
                builder: (context) => const BranchesBottomSheet(),
              );
            },
            icon: Icon(Icons.swap_horiz, size: Consts.kSizedIcon),
            label: const Text('تغيير'),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(0, Consts.kHeightButtons),
              padding: EdgeInsets.symmetric(horizontal: 16.rW),
              textStyle: AppTextStyle.textStylelabel(
                context,
              ).copyWith(fontWeight: FontWeight.bold),
              shape: RoundedRectangleBorder(borderRadius: Consts.kBorderRadius),
            ),
          ),
        ],
      ),
    );
  }
}
