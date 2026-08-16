import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerHeaderTitle extends StatelessWidget {
  final Color baseColor;
  final Color highlightColor;

  const ShimmerHeaderTitle({
    super.key,
    required this.baseColor,
    required this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: Container(
          width: 180.0,
          height: 20.0,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6.0),
          ),
        ),
      ),
    );
  }
}
