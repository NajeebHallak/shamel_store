import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_app_loadingIndicator.dart';
import 'package:al_attrash/features/store/presentation/cubit/searchproduct/searchproduct_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/search_results_widget.dart';
import 'package:al_attrash/features/store/presentation/widgets/search_suggested_keywords_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocConsumerSearch extends StatelessWidget {
  const BlocConsumerSearch({super.key, required this._searchController});

  final TextEditingController _searchController;

  @override
  Widget build(BuildContext context) {
    final List<String> _suggestedKeywords = const [
      "بنطال رجالي",
      "احذية ولادي",
      "فساتين نسائية",
      "جوارب ولادي",
      "تيشرت رجالي",
    ];

    return BlocConsumer<SearchproductCubit, SearchproductState>(
      listener: (context, state) {
        if (state is SearchProductFailure) {
          ToastHelper.showError(
            context,
            message: state.errMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is SearchProductLoading) {
          return const CustomAppLoadingIndicator();
        } else if (state is SearchProductSuccess) {
          // إذا كانت هناك نتائج معروضة أو تم البدء بالبحث، نعرض النتائج
          if (_searchController.text.trim().isNotEmpty) {
            return SearchResultsWidget(productModel: state.products);
          }

          // قبل كتابة أي نص، نعرض المقترحات
          return SearchSuggestedKeywordsWidget(
            suggestedKeywords: _suggestedKeywords,
            onKeywordSelected: (keyword) {
              _searchController.text = keyword;
              BlocProvider.of<SearchproductCubit>(
                context,
              ).loadAllProductsForSearch();
            },
          );
        } else if (state is SearchProductFailure) {
          return Center(
            child: Text(
              state.errMessage,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          );
        }

        // الحالة الإفراضية Initial State
        return SearchSuggestedKeywordsWidget(
          suggestedKeywords: _suggestedKeywords,
          onKeywordSelected: (keyword) {
            _searchController.text = keyword;
            BlocProvider.of<SearchproductCubit>(
              context,
            ).loadAllProductsForSearch();
          },
        );
      },
    );
  }
}
