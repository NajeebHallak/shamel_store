import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class CartItemCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onRemove;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(12.rW),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16.rW),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // صورة المنتج
          ClipRRect(
            borderRadius: BorderRadius.circular(12.rW),
            child: Image.asset(
              item['image'],
              width: 80.rW,
              height: 80.rW,
              fit: BoxFit.cover,
            ),
          ),
          AppGap.w16,

          // تفاصيل المنتج والكمية
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item['name'],
                        style: AppTextStyle.textStyleTitleBold(
                          context,
                        ).copyWith(fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    InkWell(
                      onTap: onRemove,
                      child: Icon(
                        Icons.close,
                        size: 20,
                        color: colorScheme.outline,
                      ),
                    ),
                  ],
                ),
                AppGap.h4,
                Text(
                  item['category'],
                  style: AppTextStyle.textStylelabel(
                    context,
                  ).copyWith(color: colorScheme.onSurfaceVariant, fontSize: 12),
                ),
                AppGap.h12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // السعر
                    Text(
                      '${(item['price'] as double).toStringAsFixed(2)} \$',
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(color: colorScheme.primary, fontSize: 16),
                    ),

                    // أزرار التحكم بالكمية المدمجة
                    Container(
                      height: 32,
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(16.rW),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            iconSize: 16,
                            icon: const Icon(Icons.remove),
                            color: colorScheme.onSurface,
                            onPressed: onDecrement,
                          ),
                          Text(
                            '${item['quantity']}',
                            style: AppTextStyle.textStyleTitleBold(
                              context,
                            ).copyWith(fontSize: 14),
                          ),
                          IconButton(
                            padding: EdgeInsets.zero,
                            iconSize: 16,
                            icon: const Icon(Icons.add),
                            color: colorScheme.onSurface,
                            onPressed: onIncrement,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
