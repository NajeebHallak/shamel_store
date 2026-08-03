import 'package:al_attrash/features/home/presentation/widgets/drinks_grid.dart';
import 'package:al_attrash/features/home/presentation/widgets/pull_handle_contaier.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class DrinkSelectionView extends StatelessWidget {
  final List<Map<String, String>> drinks;
  final Function(String) onDrinkSelected;

  const DrinkSelectionView({
    super.key,
    required this.drinks,
    required this.onDrinkSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // مقبض السحب
        PullHandleContaier(colorScheme: colorScheme),
        AppGap.h16,
        Text(
          'ماذا تحب أن تشرب اليوم؟ ☕',
          style: AppTextStyle.textStyleTitleBold(context),
          textAlign: TextAlign.center,
        ),
        AppGap.h24,
        DrinksGrid(
          drinks: drinks,
          onDrinkSelected: onDrinkSelected,
          colorScheme: colorScheme,
        ),
        AppGap.h30,
      ],
    );
  }
}
