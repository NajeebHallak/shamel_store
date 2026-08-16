import 'package:al_attrash/features/home/presentation/widgets/shimmer_header_title.dart';
import 'package:al_attrash/features/home/presentation/widgets/shimmer_horizontal_list_view.dart';
import 'package:flutter/material.dart';

class DiscountsShimmerLoading extends StatelessWidget {
  const DiscountsShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = isDark ? Colors.grey[800]! : Colors.grey[300]!;
    final highlightColor = isDark ? Colors.grey[700]! : Colors.grey[100]!;

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12.0),
          ShimmerHeaderTitle(
            baseColor: baseColor,
            highlightColor: highlightColor,
          ),
          ShimmerHorizontalListView(
            baseColor: baseColor,
            highlightColor: highlightColor,
          ),
          const SizedBox(height: 12.0),
        ],
      ),
    );
  }
}
