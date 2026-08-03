import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class SupermarketCategoryItem extends StatelessWidget {
  const SupermarketCategoryItem({
    super.key,
    required this.isSelected,
    required this.colorScheme,
    required this.category,
    required this.onTap,
  });

  final bool isSelected;
  final ColorScheme colorScheme;
  final Map<String, String> category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.rW),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: isSelected ? 80.rW : 70.rW, // تكبير الحجم عند التحديد
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(3.rW),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? colorScheme.primary
                        : Colors.transparent,
                    width: 2.rW,
                  ),
                ),
                child: CircleAvatar(
                  radius: isSelected ? 35.rW : 30.rW, // تكبير الصورة
                  backgroundImage: NetworkImage(category['image']!),
                ),
              ),
              AppGap.h8,
              Text(
                category['title']!,
                style: AppTextStyle.textStylelabel(context).copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurface,
                  fontSize: isSelected ? 12 : 10,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
