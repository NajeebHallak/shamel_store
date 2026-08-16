import 'package:flutter/material.dart';

class EmptySliverSection extends StatelessWidget {
  const EmptySliverSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const SliverToBoxAdapter(child: SizedBox.shrink());
  }
}
