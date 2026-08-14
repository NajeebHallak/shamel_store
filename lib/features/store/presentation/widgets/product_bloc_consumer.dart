import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/store/presentation/cubit/feathred_product/feathred_product_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_shimmer.dart';
import 'package:al_attrash/features/store/presentation/widgets/store_products_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/toast_helper.dart';

class ProductBlocConsumer extends StatelessWidget {
  const ProductBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeathredProductCubit, FeathredProductState>(
      listener: (context, state) {
        if (state is FeathredProductFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessag,

            l10n: AppLocalizations.of(context)!,
          );
        }
        if (state is FetchAllProductsFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessag,

            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is FeathredProductSuccess) {
          return StoreProductsSection(productMoel: state.productModel);
        } else if (state is FetchAllProductsSuccess) {
          return StoreProductsSection(productMoel: state.productModel);
        } else if (state is FeathredProductFailure) {
          return CustomErrorWidget(
            errorMessage: state.errorMessag,
            onPressed: () {},
          );
        } else if (state is FetchAllProductsFailure) {
          return CustomErrorWidget(
            errorMessage: state.errorMessag,
            onPressed: () {},
          );
        }
        {
          return ProductShimmer();
        }
      },
    );
  }
}
