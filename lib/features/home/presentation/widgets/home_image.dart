import 'package:flutter/material.dart';

class HomeImagePage extends StatelessWidget {
  const HomeImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.0), // حواف دائرية أنيقة
        child: Image.asset(
          'assets/images/image_project.png',
          width: double.infinity,
          height:
              MediaQuery.of(context).size.height * 0.33, // ثلث ارتفاع الشاشة
          fit: BoxFit.cover, // لتغطية المساحة بالكامل بدون تشويه
        ),
      ),
    );
  }
}
