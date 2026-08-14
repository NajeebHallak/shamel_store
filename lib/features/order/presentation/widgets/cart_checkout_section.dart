// import 'package:al_attrash/core/constants/app_responsive_constants.dart';
// import 'package:al_attrash/core/utils/app_text_style.dart';
// import 'package:flutter/material.dart';

// class CartCheckoutSection extends StatelessWidget {
//   final double subtotal;
//   final double deliveryFee;
//   final double total;
//   final VoidCallback onCheckout;

//   const CartCheckoutSection({
//     super.key,
//     required this.subtotal,
//     required this.deliveryFee,
//     required this.total,
//     required this.onCheckout,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Container(
//       padding: EdgeInsets.only(
//         top: 20.rH,
//         bottom: 20.rH + MediaQuery.paddingOf(context).bottom,
//         left: 20.rW,
//         right: 20.rW,
//       ),
//       decoration: BoxDecoration(
//         color: colorScheme.surface,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.05),
//             blurRadius: 10,
//             offset: const Offset(0, -5),
//           ),
//         ],
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24.rW)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ملخص السعر
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'المجموع الفرعي',
//                 style: AppTextStyle.textStylelabel(
//                   context,
//                 ).copyWith(color: colorScheme.onSurfaceVariant),
//               ),
//               Text(
//                 '${subtotal.toStringAsFixed(2)} \$',
//                 style: AppTextStyle.textStyleTitleBold(
//                   context,
//                 ).copyWith(fontSize: 16),
//               ),
//             ],
//           ),
//           AppGap.h8,
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'رسوم التوصيل',
//                 style: AppTextStyle.textStylelabel(
//                   context,
//                 ).copyWith(color: colorScheme.onSurfaceVariant),
//               ),
//               Text(
//                 '${deliveryFee.toStringAsFixed(2)} \$',
//                 style: AppTextStyle.textStyleTitleBold(
//                   context,
//                 ).copyWith(fontSize: 16),
//               ),
//             ],
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(vertical: 12),
//             child: Divider(
//               color: colorScheme.outlineVariant.withValues(alpha: 0.5),
//             ),
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'الإجمالي',
//                 style: AppTextStyle.textStyleTitle(
//                   context,
//                 ).copyWith(fontWeight: FontWeight.bold, fontSize: 18),
//               ),
//               Text(
//                 '${total.toStringAsFixed(2)} \$',
//                 style: AppTextStyle.textStyleTitleBold(
//                   context,
//                 ).copyWith(color: colorScheme.primary, fontSize: 22),
//               ),
//             ],
//           ),
//           AppGap.h20,

//           // زر إتمام الطلب
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: colorScheme.primary,
//                 foregroundColor: colorScheme.onPrimary,
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30.rW),
//                 ),
//                 elevation: 2,
//               ),
//               onPressed: onCheckout,
//               child: Text(
//                 'إتمام الطلب',
//                 style: AppTextStyle.textStyleTitleBold(
//                   context,
//                 ).copyWith(color: colorScheme.onPrimary, fontSize: 16),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class CartCheckoutSection extends StatelessWidget {
  final double subtotal;
  final double deliveryFee;
  final double total;
  final VoidCallback onCheckout;
  final bool isEditing;
  const CartCheckoutSection({
    super.key,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.onCheckout,
    required this.isEditing,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.fromLTRB(
        16.rW,
        12.rH,
        16.rW,
        12.rH + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.rW)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // سطر التفاصيل الفرعية (مختصر وأنيق)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المنتجات: ${subtotal.toStringAsFixed(2)} \$',
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12.rW,
                ),
              ),
              Text(
                'التوصيل: ${deliveryFee.toStringAsFixed(2)} \$',
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12.rW,
                ),
              ),
            ],
          ),
          AppGap.h8,
          Divider(
            height: 12.rH,
            thickness: 3,
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
          AppGap.h8,
          // السعر الإجمالي والزر بجانب بعضهما في سطر واحد
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'الإجمالي',
                      style: AppTextStyle.textStylelabel(context).copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 11.rW,
                      ),
                    ),
                    Text(
                      '${total.toStringAsFixed(2)} \$',
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(color: colorScheme.primary, fontSize: 18.rW),
                    ),
                  ],
                ),
              ),
              AppGap.w12,
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 50.rH,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.rW),
                      ),
                      elevation: 0,
                    ),
                    onPressed: onCheckout,
                    child: Text(
                      isEditing ? 'تاكيد تعديل الطلب' : 'إتمام الطلب',
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(color: colorScheme.onPrimary, fontSize: 14.rW),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
