import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class DrinksGrid extends StatelessWidget {
  const DrinksGrid({
    super.key,
    required this.drinks,
    required this.onDrinkSelected,
    required this.colorScheme,
  });

  final List<Map<String, String>> drinks;
  final Function(String) onDrinkSelected;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16.rW,
      runSpacing: 16.rH,
      alignment: WrapAlignment.center,
      children: drinks.map((drinkMap) {
        final drink = drinkMap['name']!;
        final image = drinkMap['image']!;
        return InkWell(
          onTap: () => onDrinkSelected(drink),
          borderRadius: Consts.kBorderRadius,
          child: Container(
            width: 100.rW,
            padding: EdgeInsets.symmetric(vertical: 12.rH),
            decoration: BoxDecoration(
              border: Border.all(
                color: colorScheme.primary.withValues(alpha: 0.2),
              ),
              borderRadius: Consts.kBorderRadius,
              color: colorScheme.surface,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 30.rW,
                  backgroundImage: NetworkImage(image),
                ),
                AppGap.h8,
                Text(
                  drink,
                  style: AppTextStyle.textStyleTitle(
                    context,
                  ).copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
