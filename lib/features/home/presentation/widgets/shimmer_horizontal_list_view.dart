import 'package:al_attrash/features/home/presentation/widgets/shimmer_card_item.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerHorizontalListView extends StatelessWidget {
  final Color baseColor;
  final Color highlightColor;

  const ShimmerHorizontalListView({
    super.key,
    required this.baseColor,
    required this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160.0,
      child: Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          itemCount: 3,
          itemBuilder: (context, index) {
            return const ShimmerCardItem();
          },
        ),
      ),
    );
  }
}
