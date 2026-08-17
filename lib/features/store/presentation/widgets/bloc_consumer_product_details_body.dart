import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/wigets/custom_app_loadingIndicator.dart';
import 'package:al_attrash/features/store/presentation/cubit/category_cuibit/featured_category_cubit.dart';
import 'package:al_attrash/features/store/presentation/cubit/productdetails/productdetails_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/toast_helper.dart';

class BlocConsumerProductDetailsBody extends StatelessWidget {
  const BlocConsumerProductDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductdetailsCubit, ProductdetailsState>(
      listener: (context, state) {
        if (state is DeleteProductSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم حذف المنتج بنجاح',
            l10n: AppLocalizations.of(context)!,
          );
          BlocProvider.of<FeaturedCategoryCuibit>(context).getCategory();
          GoRouter.of(context).pop();
        }
        if (state is ProductDetailsFailure) {
          ToastHelper.showError(
            context,
            message: state.errMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is ProductDetailsSuccess) {
          return ProductDetailsBody(product: state.product);
        }
        {
          return const CustomAppLoadingIndicator();
        }
      },
    );
  }
}
