import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_state.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocBuilderProductCard extends StatelessWidget {
  const BlocBuilderProductCard({
    super.key,
    required this.productModel,
    required this.colorScheme,
  });

  final ProductModel productModel;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FavoritesCubit, FavoritesState>(
      listener: (context, state) {
        // إظهار رسالة ToastHelper عند إضافة أو حذف منتج بنجاح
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
      buildWhen: (previous, state) {
        if (state is FavoriteActionSuccess &&
            state.productId == productModel.productId) {
          return true;
        }
        if (state is FavoritesSuccess) {
          return true;
        }
        return false;
      },
      builder: (context, state) {
        final cubit = BlocProvider.of<FavoritesCubit>(context);
        final bool isFavorite = cubit.isFavorite(productModel.productId);

        // 🌟 حماية الزر من الـ GestureDetector الخارجي
        // if (state is FavoritesLoading) {
        //   return Center(
        //     child: LoadingAnimationWidget.beat(
        //       // leftDotColor: const Color(0xFF1A1A3F),
        //       // rightDotColor: const Color(0xFFEA3799),
        //       size: 26,
        //       color: colorScheme.primary,
        //     ),
        //   );
        // }

        return Material(
          color: Colors.transparent, // ضروري لتأثير الـ Ripple
          // behavior: HitTestBehavior.opaque, // يضمن التقاط الضغطة تماماً
          // onTap: () {}, // يمنع وصول النقر للكرت الأب
          child: Material(
            color:
                Colors.transparent, // ضروري لعمل تأثير Ripple الخاص بـ InkWell
            child: InkWell(
              onTap: () {
                cubit.toggleFavorite(productId: productModel.productId);
              },
              borderRadius: BorderRadius.circular(50.rW),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.all(8.rW),
                decoration: BoxDecoration(
                  color: isFavorite
                      ? Colors.red.withValues(alpha: 0.1)
                      : colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.3,
                        ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isFavorite
                        ? Colors.red.withValues(alpha: 0.3)
                        : Colors.transparent,
                    width: 1.rW,
                  ),
                ),
                child: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: isFavorite ? Colors.red : colorScheme.onSurfaceVariant,
                  size: 20.rW,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
