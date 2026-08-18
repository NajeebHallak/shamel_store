import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/order/presentation/cubit/deleteorder/deleteorder_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/bloc_builder_get_orders_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrdersBody extends StatelessWidget {
  const MyOrdersBody({super.key, required this.isAllOrders});
  final bool isAllOrders;
  @override
  Widget build(BuildContext context) {
    return BlocListener<DeleteOrderCubit, DeleteOrderState>(
      listener: (context, state) {
        AppLocalizations l10n = AppLocalizations.of(context)!;
        if (state is DeleteOrderFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: l10n,
          );
        } else if (state is DeleteOrderSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم حذف الطلب بنجاح',
            l10n: l10n,
          );
        }
      },
      child: BlocBuilderGetUserOrdersCubit(isAllOrders: isAllOrders),
    );
  }
}
