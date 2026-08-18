import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/custom_app_loadingIndicator.dart';
import 'package:al_attrash/core/wigets/custom_empty_widget.dart';
import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/get_orders/get_orders_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/order_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BlocBuilderGetUserOrdersCubit extends StatelessWidget {
  const BlocBuilderGetUserOrdersCubit({super.key, required this.isAllOrders});
  final bool isAllOrders;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetOrdersCubit, GetOrdersState>(
      builder: (context, state) {
        if (state is GetOrdersLoadingState) {
          return CustomAppLoadingIndicator();
        } else if (state is GetOrdersFailureState) {
          return CustomErrorWidget(
            errorMessage: state.errorMessage,
            onPressed: () {
              isAllOrders
                  ? BlocProvider.of<GetOrdersCubit>(context).getAllOrders()
                  : BlocProvider.of<GetOrdersCubit>(context).getUserOrders();
            },
          );
        } else if (state is GetOrdersSuccessState) {
          final List<OrderModel> orders = state.orders;
          if (orders.isEmpty) {
            return CustomEmptyWidget(
              onPressed: () {
                // التوجيه للرئيسية أو التبويب الأول (تصفح المنتجات)
                GoRouter.of(context).pop();
              },
              icon: Icons.receipt_long_outlined,
              title: 'سجل الطلبات فارغ!',
              subTitle:
                  'لم تقم بإجراء أي طلبات حتى الآن. استكشف منتجاتنا المميزة وابدأ رحلة التسوق اليوم!',
              iconText: 'استكشف المنتجات الآن',
              iconInBotton: const Icon(Icons.storefront_outlined),
            );
          }
          return ListView.separated(
            padding: Consts.kPadding,
            itemCount: state.orders.length,
            separatorBuilder: (context, index) => AppGap.h12,
            itemBuilder: (context, index) {
              final order = state.orders;
              return OrderCardItem(
                orderModel: order[index],
                orderNumber: index,
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
