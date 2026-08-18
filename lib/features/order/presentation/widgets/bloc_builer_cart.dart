import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/custom_empty_widget.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:al_attrash/features/order/presentation/cubit/add_order/add_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/update_order/update_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart_checkout_section.dart';
import 'package:al_attrash/features/order/presentation/widgets/custom_cart_header.dart';
import 'package:al_attrash/features/order/presentation/widgets/product_basket.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BlocBuilerCart extends StatelessWidget {
  const BlocBuilerCart({super.key, required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final cartCubit = BlocProvider.of<CartCubit>(context);
        final cartItems = cartCubit.cartItems;

        if (cartItems.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomEmptyWidget(
                icon: Icons.shopping_cart_outlined,
                subTitle:
                    'أضف بعض المنتجات الرائعة لتبدأ التسوق، أو استعرض طلباتك السابقة',
                title: 'سلتك فارغة!',
                iconText: 'عرض طلباتي',
                iconInBotton: const Icon(Icons.receipt_long_outlined),
                onPressed: () {
                  GoRouter.of(context).push(AppPageName.MyOrdersPage);
                },
              ),
              if (CacheHelper.isAdmin) ...[
                AppGap.h16,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.rW),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        GoRouter.of(
                          context,
                        ).push(AppPageName.MyOrdersPage, extra: true);
                      },
                      icon: const Icon(Icons.admin_panel_settings_outlined),
                      label: const Text('عرض جميع طلبات المستخدمين'),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12.rH),
                        shape: RoundedRectangleBorder(
                          borderRadius: Consts.kBorderRadius,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        }

        double subtotal = cartCubit.totalCartPrice;
        double deliveryFee = 2.00;
        double total = subtotal + deliveryFee;
        final isEditing = cartCubit.editingOrderId != null;
        return Column(
          children: [
            CustomCartHeader(colorScheme: colorScheme, cartCubit: cartCubit),
            ProductBasket(cartItems: cartItems, cartCubit: cartCubit),
            CartCheckoutSection(
              subtotal: subtotal,
              deliveryFee: deliveryFee,
              total: total,
              isEditing: isEditing, // 👈 التمرير لمعرفة الحالة
              onCheckout: () {
                if (isEditing) {
                  final orderId = cartCubit.editingOrderId;

                  if (orderId != null) {
                    // 🟢 1. بناء قائمة UpdateOrderItemRequest
                    final updateItems = cartItems.map((item) {
                      return UpdateOrderItemRequest(
                        id: item.productId, // أو 0 حسب المتطلب لديك
                        orderId: orderId,
                        productId: item.productId,
                        quantity: item.quantity,
                        unitPrice: item.price,
                        discountValue: 0.0,
                      );
                    }).toList();

                    // 🟢 2. بناء كائن UpdateOrderRequest
                    final updateOrderRequest = UpdateOrderRequest(
                      id: orderId,
                      userId:
                          cartCubit.editingUserId ??
                          0, // سيتم تحديثه لاحقاً بـ copyWith داخل الـ Repo
                      orderStatus: cartCubit.editingOrderStatus ?? 1,
                      paymentMethod: cartCubit.editingPaymentMethod ?? 1,
                      totalAmount: total,
                      orderItems: updateItems,
                    );

                    // 🟢 3. استدعاء دالة التعديل ممرراً orderId و updateOrderRequest
                    BlocProvider.of<UpdateOrderCubit>(
                      context,
                    ).updateOrder(orderId, updateOrderRequest);
                  }
                } else {
                  // 🟢 1. تحويل عناصر السلة إلى CreateOrderItemRequest
                  final orderItems = cartItems.map((item) {
                    return CreateOrderItemRequest(
                      productId: item.productId,
                      quantity: item.quantity,
                      unitPrice: item.price,
                    );
                  }).toList();

                  // 🟢 2. بناء request الخاص بإنشاء الطلب
                  final createOrderRequest = CreateOrderRequest(
                    paymentMethod: 1, // 1 للدفع عند الاستلام
                    totalAmount: total,
                    orderItems: orderItems,
                  );

                  // 🟢 3. إرسال الطلب عبر الكيوبت
                  BlocProvider.of<AddOrderCubit>(
                    context,
                  ).addOrder(createOrderRequest);
                }
              },
            ),
          ],
        );
      },
    );
  }
}
