import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/home/presentation/cubit/discounts/discounts_cubit.dart';
import 'package:al_attrash/features/home/presentation/widgets/discounts_shimmer_loading.dart';
import 'package:al_attrash/features/home/presentation/widgets/discounts_success-content.dart';
import 'package:al_attrash/features/home/presentation/widgets/empty_sliver_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiscountsSliverSection extends StatelessWidget {
  const DiscountsSliverSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DiscountsCubit, DiscountsState>(
      listener: handleDiscountsStateListener,
      builder: (context, state) {
        if (state is DiscountsLoading) {
          return const DiscountsShimmerLoading();
        }

        if (state is DiscountsSuccess) {
          if (state.discounts.isEmpty) {
            return const EmptySliverSection();
          }
          return DiscountsSuccessContent(discounts: state.discounts);
        }

        return const EmptySliverSection();
      },
    );
  }

  void handleDiscountsStateListener(
    BuildContext context,
    DiscountsState state,
  ) {
    if (state is DiscountsFailure) {
      ToastHelper.showError(
        context,
        message: state.errorMessage,
        l10n: AppLocalizations.of(context)!,
      );
    }
  }
}
