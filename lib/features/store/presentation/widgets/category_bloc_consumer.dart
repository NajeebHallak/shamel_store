import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/store/presentation/cubit/category_cuibit/featured_category_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/category_shimmer.dart';
import 'package:al_attrash/features/store/presentation/widgets/store_categories_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/toast_helper.dart' show ToastHelper;

class CategoryBlocConsumer extends StatelessWidget {
  const CategoryBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeaturedCategoryCuibit, FeaturedCategoryState>(
      listener: (context, state) {
        if (state is CategoryCuibitFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is CategoryCuibitSuccess) {
          return StoreCategoriesSection(categoryModel: state.categoryModel);
        }
        if (state is CategoryCuibitLoding) {
          return CatedgoryShimmer();
        }
        return SizedBox();
      },
    );
  }
}
