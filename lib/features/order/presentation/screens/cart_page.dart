import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart_checkout_section.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart_item_card.dart';
import 'package:al_attrash/features/order/presentation/widgets/empty_cart_widget.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // بيانات تجريبية (Dummy Data) لصفحة السلة
  List<Map<String, dynamic>> cartItems = [
    {
      'id': '1',
      'name': 'كوكا كولا علب',
      'category': 'المشروبات الباردة',
      'price': 2.99,
      'image': 'assets/images/images (1).jpg',
      'quantity': 2,
    },
    {
      'id': '2',
      'name': 'شوكولاتة سنيكرز',
      'category': 'الاكلات الاجنبي',
      'price': 1.50,
      'image': 'assets/images/images (1).jpg',
      'quantity': 5,
    },
    {
      'id': '3',
      'name': 'قهوة اسبريسو',
      'category': 'القهوة',
      'price': 4.99,
      'image': 'assets/images/images (1).jpg',
      'quantity': 1,
    },
  ];

  double get subtotal => cartItems.fold(
    0,
    (sum, item) =>
        sum + ((item['price'] as double) * (item['quantity'] as int)),
  );
  double get deliveryFee => 2.00; // تكلفة توصيل ثابتة تجريبية
  double get total => subtotal + deliveryFee;

  void _incrementQuantity(int index) {
    setState(() {
      cartItems[index]['quantity'] = (cartItems[index]['quantity'] as int) + 1;
    });
  }

  void _decrementQuantity(int index) {
    setState(() {
      if ((cartItems[index]['quantity'] as int) > 1) {
        cartItems[index]['quantity'] =
            (cartItems[index]['quantity'] as int) - 1;
      }
    });
  }

  void _removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'سلة المشتريات',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        elevation: 0,
        actions: [
          if (cartItems.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_sweep_outlined, color: colorScheme.error),
              onPressed: () {
                setState(() {
                  cartItems.clear();
                });
              },
            ),
        ],
      ),
      body: cartItems.isEmpty
          ? const EmptyCartWidget()
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.rW,
                      vertical: 16,
                    ),
                    itemCount: cartItems.length,
                    separatorBuilder: (context, index) => AppGap.h16,
                    itemBuilder: (context, index) {
                      return CartItemCard(
                        item: cartItems[index],
                        onRemove: () => _removeItem(index),
                        onIncrement: () => _incrementQuantity(index),
                        onDecrement: () => _decrementQuantity(index),
                      );
                    },
                  ),
                ),
                CartCheckoutSection(
                  subtotal: subtotal,
                  deliveryFee: deliveryFee,
                  total: total,
                  onCheckout: () {
                    // TODO: الانتقال لصفحة الدفع
                  },
                ),
              ],
            ),
    );
  }
}
