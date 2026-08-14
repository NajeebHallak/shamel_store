import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/order/presentation/cubit/add_order/add_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/update_order/update_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/bloc_builer_cart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BlocListenerAddOrderAndUpdateOrder extends StatelessWidget {
  const BlocListenerAddOrderAndUpdateOrder({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return MultiBlocListener(
      listeners: [
        // 1. الاستماع لحالة إنشاء طلب جديد
        BlocListener<AddOrderCubit, AddOrderState>(
          listener: (context, state) {
            if (state is AddOrderSuccessState) {
              // 2. إظهار رسالة النجاح
              ToastHelper.showSuccess(
                context,
                message: 'تم اضافة الطلب بنجاح',
                l10n: AppLocalizations.of(context)!,
              );
              BlocProvider.of<CartCubit>(context).clearCart();
              GoRouter.of(
                context,
              ).push(AppPageName.OrderDetailsPage, extra: state.order);
            } else if (state is AddOrderFailureState) {
              ToastHelper.showError(
                context,
                message: state.errorMessage,
                l10n: AppLocalizations.of(context)!,
              );
            }
          },
        ),

        // 2. 🟢 الاستماع لحالة تعديل الطلب القائم
        BlocListener<UpdateOrderCubit, UpdateOrderState>(
          listener: (context, state) {
            if (state is UpdateOrderSuccessState) {
              // 1. مسح عناصر السلة وتصفير ID التعديل
              BlocProvider.of<CartCubit>(context).clearCart();

              // 2. إظهار رسالة النجاح
              ToastHelper.showSuccess(
                context,
                message: 'تم تعديل الطلب بنجاح',
                l10n: AppLocalizations.of(context)!,
              );

              GoRouter.of(context).push(AppPageName.MyOrdersPage);
            } else if (state is UpdateOrderFailureState) {
              ToastHelper.showError(
                context,
                message: state.errorMessage,
                l10n: AppLocalizations.of(context)!,
              );
            }
          },
        ),
      ],
      // 🟢 محتوى الصفحة الأصلي الخاص بك (BlocBuilerCart)
      child: BlocBuilerCart(colorScheme: colorScheme),
    );
  }
}
