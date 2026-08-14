import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/order/data/model/cart/cart_item_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductBottomActionRow extends StatelessWidget {
  final ProductModel product;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const ProductBottomActionRow({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.only(
        top: 12,
        bottom:
            12 +
            MediaQuery.paddingOf(
              context,
            ).bottom, // تعويض عن الـ SafeArea بطريقة صحيحة
        left: 20.rW,
        right: 20.rW,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.rW)),
      ),
      child: Row(
        children: [
          // السعر
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الإجمالي',
                style: AppTextStyle.textStylelabel(
                  context,
                ).copyWith(color: colorScheme.onSurfaceVariant, fontSize: 12),
              ),
              Text(
                '${product.price * quantity}',
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(color: colorScheme.primary, fontSize: 18),
              ),
            ],
          ),
          AppGap.w16,
          // أزرار التحكم بالكمية
          Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border.all(color: colorScheme.outlineVariant),
              borderRadius: BorderRadius.circular(20.rW),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 18,
                  icon: const Icon(Icons.remove),
                  color: colorScheme.onSurface,
                  onPressed: onDecrement,
                ),
                Text(
                  '$quantity',
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 14),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 18,
                  icon: const Icon(Icons.add),
                  color: colorScheme.onSurface,
                  onPressed: onIncrement,
                ),
              ],
            ),
          ),
          AppGap.w12,
          // زر إضافة للسلة
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme.primary,
                foregroundColor: colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.rW),
                ),
                elevation: 2,
              ),
              onPressed: () {
                final CartItemModel newItem = CartItemModel(
                  productId: product.productId,
                  name: product.name,
                  price: product.price,
                  imageUrl: product.imageUrl,
                  categoryName: product.category!.name!,
                  quantity: quantity,
                );
                BlocProvider.of<CartCubit>(context).addToCart(newItem);
                ToastHelper.showSuccess(
                  context,
                  message:
                      'تمت إضافة $quantityقطع من ${product.name} إلى السلة \nتم اضافة طلبك الى سلتك\nيمكنك مراجعة سلتك',
                  l10n: AppLocalizations.of(context)!,
                );
                GoRouter.of(context).pop();
              },
              child: Text(
                'أضف للسلة',
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(color: colorScheme.onPrimary, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
