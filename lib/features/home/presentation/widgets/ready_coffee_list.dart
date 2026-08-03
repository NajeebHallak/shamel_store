import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/home/presentation/widgets/ready_coffee_card.dart';
import 'package:flutter/material.dart';

class ReadyCoffeeList extends StatelessWidget {
  const ReadyCoffeeList({super.key, required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    final coffees = ['اسبريسو', 'كابتشينو', 'لاتيه', 'أمريكانو'];
    // صور مؤقتة من الإنترنت حتى تقوم بربط الـ API الخاص بك
    final coffeeImages = [
      'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?q=80&w=300',
      'https://images.unsplash.com/photo-1534778101976-62847782c213?q=80&w=300',
      'https://images.unsplash.com/photo-1570968915860-54d5c3ea8bdd?q=80&w=300',
      'https://images.unsplash.com/photo-1559525839-b184a4d698c7?q=80&w=300',
    ];
    return SizedBox(
      height: 180.rH,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: AppPaddings.screenPadding.horizontal / 2,
        ),
        itemCount: 4,
        itemBuilder: (context, index) {
          return ReadyCoffeeCard(
            coffees: coffees[index],
            colorScheme: colorScheme,
            coffeeImages: coffeeImages[index],
          );
        },
      ),
    );
  }
}
