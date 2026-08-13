import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomAppLoadingIndicator extends StatelessWidget {
  const CustomAppLoadingIndicator({super.key, this.size = 50.0});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.inkDrop(
        // جلب اللون الرئيسي تلقائياً من الـ Theme الخاص بالتطبيق
        color: Theme.of(context).colorScheme.primary,
        size: size,
      ),
    );
  }
}
