import 'package:al_attrash/features/home/presentation/widgets/branch_card_container.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';

class HomeBranchHeader extends StatelessWidget {
  const HomeBranchHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Consts.kPadding,
      child: const BranchCardContainer(),
    );
  }
}
