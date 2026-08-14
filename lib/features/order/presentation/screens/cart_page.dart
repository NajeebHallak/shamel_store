import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/order/data/repository/orders_repo_impl.dart';
import 'package:al_attrash/features/order/presentation/cubit/add_order/add_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/update_order/update_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/blocL_lstener_add_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AddOrderCubit(getIt.get<OrdersRepoImpl>()),
        ),
        BlocProvider(
          create: (context) => UpdateOrderCubit(getIt.get<OrdersRepoImpl>()),
        ),
      ],
      child: BlocListenerAddOrderAndUpdateOrder(),
    );
  }
}
