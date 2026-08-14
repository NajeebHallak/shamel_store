import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OrderBottomActionBar extends StatelessWidget {
  final OrderModel order;
  const OrderBottomActionBar({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(16.rW),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.rW)),
        border: Border.all(color: colorScheme.primary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1️⃣ زر تأكيد عملية الدفع (الزر الرئيسي)
          _ConfirmPaymentButton(colorScheme: colorScheme, onPressed: () {}),
          AppGap.h10,

          // 2️⃣ زر تعديل الطلب (الزر الثانوي)
          _EditOrderButton(
            colorScheme: colorScheme,
            onPressed: () {
              // 1️⃣ شحن السلة ببيانات الطلب
              BlocProvider.of<CartCubit>(context).loadOrderForEditing(order);

              // 3️⃣ العودة للصفحة الرئيسية (التي تحتوي على التبويبات)
              GoRouter.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}

class _ConfirmPaymentButton extends StatelessWidget {
  final ColorScheme colorScheme;
  final void Function() onPressed;
  const _ConfirmPaymentButton({
    required this.colorScheme,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.rH,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.check_circle_rounded),
        label: Text(
          'تأكيد عملية الدفع',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(color: colorScheme.onPrimary, fontSize: 15.rW),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.rW),
          ),
        ),
      ),
    );
  }
}

class _EditOrderButton extends StatelessWidget {
  final ColorScheme colorScheme;
  final void Function() onPressed;
  const _EditOrderButton({required this.colorScheme, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.rH,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(Icons.edit_note_rounded, color: colorScheme.primary),
        label: Text(
          'تعديل الطلب',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(color: colorScheme.primary, fontSize: 15.rW),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.4),
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.rW),
          ),
        ),
      ),
    );
  }
}
