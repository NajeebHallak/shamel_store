import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CatedgoryShimmer extends StatelessWidget {
  const CatedgoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:
          60, // إزالة width: 120 من الاب لكي تأخذ القائمة عرض الشاشة بالكامل
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 6.0.rW,
          ), // إضافة مسافة بين العناصر
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: 100, // ✅ تحديد عرض محدد لكل عنصر بدلاً من double.infinity
              height: 60, // ✅ جعل الارتفاع متوافقاً مع SizedBox الخارجي
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
