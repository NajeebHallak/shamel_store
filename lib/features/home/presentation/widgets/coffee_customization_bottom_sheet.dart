import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'drink_selection_view.dart';

class CoffeeCustomizationBottomSheet extends StatelessWidget {
  const CoffeeCustomizationBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Replace with Cubit/Bloc state.
    // For now, we use static dummy variables to represent the UI state
    // so that the widgets remain pure and stateless.

    // final int step = initialDrink != null ? 1 : 0;
    // final String? selectedDrink = initialDrink;
    // final bool isFavorite = false;
    // final String selectedSize = 'متوسط';
    // final double sugarLevel = 2;
    // final String selectedMilk = 'كامل';
    // final List<String> addons = [];

    final List<Map<String, String>> drinks = [
      {
        'name': 'اسبريسو',
        'image':
            'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?q=80&w=200',
      },
      {
        'name': 'كابتشينو',
        'image':
            'https://images.unsplash.com/photo-1534778101976-62847782c213?q=80&w=200',
      },
      {
        'name': 'موكا',
        'image':
            'https://images.unsplash.com/photo-1572442388796-11668a67e53d?q=80&w=200',
      },
      {
        'name': 'لاتيه',
        'image':
            'https://images.unsplash.com/photo-1570968915860-54d5c301fa9f?q=80&w=200',
      },
      {
        'name': 'أمريكانو',
        'image':
            'https://images.unsplash.com/photo-1551030173-122aabc4489c?q=80&w=200',
      },
      {
        'name': 'ميكياتو',
        'image':
            'https://images.unsplash.com/photo-1485808191679-5f86510681a2?q=80&w=200',
      },
      {
        'name': 'فلات وايت',
        'image':
            'https://images.unsplash.com/photo-1582213782179-e0d53f98f2ca?q=80&w=200',
      },
      {
        'name': '3 بـ 1',
        'image':
            'https://images.unsplash.com/photo-1559525839-b184a4d698c7?q=80&w=200',
      },
      {
        'name': 'زهورات',
        'image':
            'https://images.unsplash.com/photo-1597481499750-3e6b22637e12?q=80&w=200',
      },
      {
        'name': 'شاي أسود',
        'image':
            'https://images.unsplash.com/photo-1576092768241-dec231879fc3?q=80&w=200',
      },
      {
        'name': 'شاي أخضر',
        'image':
            'https://images.unsplash.com/photo-1606842718104-a694666d9203?q=80&w=200',
      },
      {
        'name': 'خلطات العطار',
        'image':
            'https://images.unsplash.com/photo-1596547609652-9fc5d8d42e4b?q=80&w=200',
      },
      {
        'name': 'قهوة تركية',
        'image':
            'https://images.unsplash.com/photo-1541167760496-1628856ab772?q=80&w=200',
      },
      {
        'name': 'قهوة فرنسية',
        'image':
            'https://images.unsplash.com/photo-1578314675249-a6910f80cc4e?q=80&w=200',
      },
      {
        'name': 'آيس كوفي',
        'image':
            'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?q=80&w=200',
      },
      {
        'name': 'ماتشا',
        'image':
            'https://images.unsplash.com/photo-1515823662972-da6a2e4d3002?q=80&w=200',
      },
    ];

    return FractionallySizedBox(
      heightFactor: 0.85.rSp,
      child: Container(
        padding: Consts.kPadding,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Consts.kBorderCircularSheet),
        ),
        child: SingleChildScrollView(
          // TODO: Wrap this child with a BlocBuilder later
          child: DrinkSelectionView(
            drinks: drinks,
            onDrinkSelected: (drink) {
              // TODO: trigger context.read<CoffeeCubit>().selectDrink(drink);
            },
          ),
          // step == 0   ?
          // : DrinkCustomizationView(
          //     selectedDrink: selectedDrink ?? '',
          //     drinkImage: drinks.firstWhere(
          //       (e) => e['name'] == selectedDrink,
          //       orElse: () => drinks.first,
          //     )['image']!,
          //     isFavorite: isFavorite,
          //     selectedSize: selectedSize,
          //     sugarLevel: sugarLevel,
          //     selectedMilk: selectedMilk,
          //     addons: addons,
          //     onBack: () {
          //       // TODO: trigger context.read<CoffeeCubit>().goBack();
          //     },
          //     onToggleFavorite: () {
          //       // TODO: trigger context.read<CoffeeCubit>().toggleFavorite();
          //     },
          //     onSizeChanged: (size) {
          //       // TODO: trigger context.read<CoffeeCubit>().changeSize(size);
          //     },
          //     onSugarChanged: (level) {
          //       // TODO: trigger context.read<CoffeeCubit>().changeSugar(level);
          //     },
          //     onMilkChanged: (milk) {
          //       // TODO: trigger context.read<CoffeeCubit>().changeMilk(milk);
          //     },
          //     onAddonToggled: (addon, isSelected) {
          //       // TODO: trigger context.read<CoffeeCubit>().toggleAddon(addon, isSelected);
          //     },
          //     onAddToCart: () {
          //       // TODO: trigger context.read<CoffeeCubit>().addToCart();
          //       Navigator.pop(context);
          //     },
          //   ),
        ),
      ),
    );
  }
}
