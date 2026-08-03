import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/home/presentation/widgets/coffee_customization_bottom_sheet.dart';
import 'package:al_attrash/features/home/presentation/widgets/coffee_card_content.dart';
import 'package:flutter/material.dart';

class ReadyCoffeeCard extends StatelessWidget {
  const ReadyCoffeeCard({
    super.key,
    required this.coffees,
    required this.colorScheme,
    required this.coffeeImages,
  });

  final String coffees;
  final ColorScheme colorScheme;
  final String coffeeImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.rW),
      child: InkWell(
        borderRadius: Consts.kBorderRadius,
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const CoffeeCustomizationBottomSheet(),
          );
        },
        child: CoffeeCardContent(
          colorScheme: colorScheme,
          coffeeImages: coffeeImages,
          coffees: coffees,
        ),
      ),
    );
  }
}
