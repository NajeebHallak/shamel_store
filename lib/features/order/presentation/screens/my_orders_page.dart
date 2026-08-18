import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/order/data/repository/orders_repo_impl.dart';
import 'package:al_attrash/features/order/presentation/cubit/deleteorder/deleteorder_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/my_orders_app_bar.dart';
import 'package:al_attrash/features/order/presentation/widgets/my_orders_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrdersPage extends StatelessWidget {
  final bool isAllOrders;
  const MyOrdersPage({super.key, required this.isAllOrders});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DeleteOrderCubit(getIt.get<OrdersRepoImpl>()),
      child: Scaffold(
        appBar: MyOrdersAppBar(
          context: context,
          text: isAllOrders ? 'جميع طلبات المستحدمين' : 'طلباتي',
        ),
        body: MyOrdersBody(isAllOrders: isAllOrders),
      ),
    );
  }
}
