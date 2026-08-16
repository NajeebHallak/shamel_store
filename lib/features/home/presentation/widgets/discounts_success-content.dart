import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:al_attrash/features/home/presentation/widgets/discounts_horizontal_list_view.dart';
import 'package:al_attrash/features/home/presentation/widgets/discounts_section_header.dart';
import 'package:flutter/material.dart';

class DiscountsSuccessContent extends StatelessWidget {
  final List<DiscountModel>
  discounts; // استبدلها بـ List<DiscountModel> عند التعديل

  const DiscountsSuccessContent({super.key, required this.discounts});
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12.0),
          const DiscountsSectionHeader(),
          DiscountsHorizontalListView(discounts: discounts),
          const SizedBox(height: 12.0),
        ],
      ),
    );
  }
}
