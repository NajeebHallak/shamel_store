import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/presentation/widgets/order_bottom_action_bar.dart';
import 'package:al_attrash/features/order/presentation/widgets/order_details_app_bar.dart';
import 'package:al_attrash/features/order/presentation/widgets/order_details_body.dart';
import 'package:flutter/material.dart';

class OrderDetailsPage extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Scaffold(
        backgroundColor: colorScheme.surfaceContainerLowest,
        appBar: OrderDetailsAppBar(context: context),
        body: OrderDetailsBody(order: order),

        // 🔹 زرين التحكم أسفل الشاشة
        bottomNavigationBar: OrderBottomActionBar(order: order),
      ),
    );
  }
}
