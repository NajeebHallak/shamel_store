import 'package:flutter/material.dart';

class DiscountsSectionHeader extends StatelessWidget {
  const DiscountsSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Text(
        'أقوى العروض والتخفيضات 🏷️',
        style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold),
      ),
    );
  }
}
