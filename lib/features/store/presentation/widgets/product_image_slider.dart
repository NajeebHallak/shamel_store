import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ProductImageSlider extends StatelessWidget {
  final List<String> images;
  final String heroTag;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  const ProductImageSlider({
    super.key,
    required this.images,
    required this.heroTag,
    required this.currentIndex,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        // سلايدر الصور
        SizedBox(
          height: 400.rH, // 👈 تكبير ارتفاع الصورة لتملأ جزءاً جيداً من الشاشة
          width: double.infinity,
          child: PageView.builder(
            itemCount: images.length,
            onPageChanged: onPageChanged,
            itemBuilder: (context, index) {
              // نستخدم نفس التاج الخاص بالبطل (Hero) للحصول على حركة سلسة من الصفحة السابقة
              return Hero(
                tag: heroTag,
                child: CachedNetworkImage(
                  imageUrl: images[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  // 🟢 مؤشر التحميل أثناء جلب الصورة من الشبكة
                  placeholder: (context, url) => Center(
                    child: LoadingAnimationWidget.hexagonDots(
                      color: Theme.of(context).colorScheme.primary,
                      size: 40.0,
                    ),
                  ),
                  // 🔴 شكل احتياطي في حال فشل تحميل الصورة
                  errorWidget: (context, url, error) => Icon(
                    Icons.broken_image,
                    color: Theme.of(context).colorScheme.error,
                    size: 40.0,
                  ),
                ),
                //  Image.network(
                //   images[index],
                //   fit: BoxFit.cover, // 👈 جعل الصورة تغطي المساحة بالكامل
                //   width: double.infinity,
                // ),
              );
            },
          ),
        ),
        AppGap.h16,

        // مؤشر الصور (Dots)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(images.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 4.rW),
              height: 8.rH,
              width: currentIndex == index ? 24.rW : 8.rW,
              decoration: BoxDecoration(
                color: currentIndex == index
                    ? colorScheme.primary
                    : colorScheme.primary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4.rW),
              ),
            );
          }),
        ),
      ],
    );
  }
}
