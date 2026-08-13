import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_app_loadingIndicator.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_state.dart';
import 'package:al_attrash/features/favorites/presentation/widgets/favorite_productsIs_empty.dart';
import 'package:al_attrash/features/favorites/presentation/widgets/favorites_app_bar.dart';
import 'package:al_attrash/features/favorites/presentation/widgets/favorites_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<FavoritesCubit>(context).fetchFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        const FavoritesAppBar(),
        BlocConsumer<FavoritesCubit, FavoritesState>(
          listener: (context, state) {
            // إظهار رسالة SnackBar عند إضافة أو حذف منتج بنجاح
            if (state is FavoriteActionSuccess) {
              ToastHelper.showSuccess(
                context,
                message: state.message,
                l10n: AppLocalizations.of(context)!,
              );
            } else if (state is FavoritesFailure) {
              ToastHelper.showError(
                context,
                message: state.errMessage,
                l10n: AppLocalizations.of(context)!,
              );
            }
          },
          builder: (context, state) {
            final favoritesCubit = BlocProvider.of<FavoritesCubit>(context);
            final favoriteProducts = favoritesCubit.favoriteProducts;

            // 1. حالة التحميل الأولي
            if (state is FavoritesLoading && favoriteProducts.isEmpty) {
              return const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: CustomAppLoadingIndicator()),
              );
            }

            // 2. حالة الفشل ولم تجلب أي داتا من قبل
            if (state is FavoritesFailure && favoriteProducts.isEmpty) {
              return SliverToBoxAdapter(
                child: Center(
                  child: Text(
                    state.errMessage,
                    style: AppTextStyle.textStyleTitleBold(context),
                  ),
                ),
              );
            }

            // 3. حالة عدم وجود منتجات مفضلة (القائمة فارغة)
            if (favoriteProducts.isEmpty) {
              return FavoriteProductsIsEmpty(colorScheme: colorScheme);
            }

            // 4. حالة وجود منتجات داخل المفضلة
            return FavoritesBody(favoriteProducts: favoriteProducts);
          },
        ),
      ],
    );
  }
}
