import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/confirm_delete_dialog.dart';
import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:al_attrash/features/home/presentation/cubit/managediscounts/managediscounts_cubit.dart';
import 'package:al_attrash/features/home/presentation/widgets/discount_coupon_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DiscountsHorizontalListView extends StatelessWidget {
  final List<DiscountModel> discounts;

  const DiscountsHorizontalListView({super.key, required this.discounts});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160.0,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: discounts.length,
        itemBuilder: (context, index) {
          return DiscountCouponCard(
            onEdit: () {
              // الانتقال لشاشة التعديل وتمرير النموذج
              GoRouter.of(
                context,
              ).push(AppPageName.SaveDiscountPage, extra: discounts[index]);
            },
            onDelete: () {
              // استدعاء دالة الحذف من الكيوبت
              ConfirmDeleteDialog.show(
                context,
                content:
                    'هل أنت متأكد من حذف كود الخصم هذا؟ لا يمكن التراجع عن هذا الإجراء.',
                onConfirm: () {
                  BlocProvider.of<ManageDiscountsCubit>(
                    context,
                  ).deleteDiscount(discounts[index].discountId);
                },
                title: 'حذف الكوبون',
              );
            },
            discount: discounts[index],
          );
        },
      ),
    );
  }
}
