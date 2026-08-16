import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/home/presentation/cubit/discounts/discounts_cubit.dart';
import 'package:al_attrash/features/home/presentation/cubit/managediscounts/managediscounts_cubit.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocBuilderHomePage extends StatelessWidget {
  const BlocBuilderHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ManageDiscountsCubit, ManageDiscountsState>(
      listener: (context, state) {
        final l10n = AppLocalizations.of(context)!;

        if (state is AddDiscountSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم إضافة كود الخصم بنجاح! 🚀',
            l10n: l10n,
          );
          // 🔄 تحديث بيانات القائمة فوراً
          BlocProvider.of<DiscountsCubit>(context).getDiscounts();
        } else if (state is UpdateDiscountSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم تعديل كود الخصم بنجاح! 🎯',
            l10n: l10n,
          );
          // 🔄 تحديث بيانات القائمة فوراً
          BlocProvider.of<DiscountsCubit>(context).getDiscounts();
        } else if (state is DeleteDiscountSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم حذف كود الخصم بنجاح! 🎯',
            l10n: l10n,
          );
          // 🔄 تحديث بيانات القائمة فوراً
          BlocProvider.of<DiscountsCubit>(context).getDiscounts();
        } else if (state is ManageDiscountsFailure) {
          ToastHelper.showError(context, message: state.errMessage, l10n: l10n);
        }
      },
      child: HomeBody(),
    );
  }
}
