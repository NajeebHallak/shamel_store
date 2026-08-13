import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/custom_search_bar.dart';
import 'package:al_attrash/features/store/presentation/cubit/searchproduct/searchproduct_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/bloc_consumer_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBody extends StatelessWidget {
  SearchBody({super.key});

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: Consts.kPadding,
            child: CustomSearchBar(
              controller: _searchController,
              hintText: 'ابحث عن منتجات...',
              autofocus: true,
              // // الفلترة الفورية المباشرة أثناء الكتابة عبر الـ Cubit
              // onChanged: (query) {
              //   BlocProvider.of<SearchproductCubit>(
              //     context,
              //   ).searchProducts(query);
              // },
              onSubmitted: (query) {
                BlocProvider.of<SearchproductCubit>(
                  context,
                ).loadAllProductsForSearch();
              },
              onFilterTap: () {
                // TODO: Open filter
              },
            ),
          ),
          Expanded(
            child: BlocConsumerSearch(searchController: _searchController),
          ),
        ],
      ),
    );
  }
}
