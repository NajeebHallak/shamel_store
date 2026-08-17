import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/feathred_product/feathred_product_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/store_category_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class StoreCategoriesSection extends StatefulWidget {
  final List<CategoryModel> categoryModel;
  const StoreCategoriesSection({super.key, required this.categoryModel});

  @override
  State<StoreCategoriesSection> createState() => _StoreCategoriesSectionState();
}

class _StoreCategoriesSectionState extends State<StoreCategoriesSection> {
  int _selectedIndex = 0; // الخيار الافتراضي هو 0 (عنصر "الكل")
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // ✅ طلب جميع المنتجات افتراضياً عند تحميل الصفحة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // BlocProvider.of<FeathredProductCubit>(context).getAllProducts();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onCategorySelected(int index, BuildContext context) {
    if (_selectedIndex == index) return;

    setState(() {
      _selectedIndex = index;
    });

    final cubit = BlocProvider.of<FeathredProductCubit>(context);

    // 🔄 إذا كان الخيار المُنقَر هو "الكل" (index == 0)
    if (index == 0) {
      cubit.getAllProducts();
    } else {
      // 🏷️ القسم المحدد هو index - 1 بسب وجود عنصر "الكل" في البداية
      final selectedCategory = widget.categoryModel[index - 1];
      cubit.getProduct(idCategody: selectedCategory.categoryId!);
    }

    // 📐 تحريك القائمة الأفقية ليكون العنصر المختار في المنتصف
    final double itemTotalWidth = 84.rW + 16.rW;
    final double screenWidth = MediaQuery.of(context).size.width;
    double offset =
        (index * itemTotalWidth) - (screenWidth / 2) + (itemTotalWidth / 2);

    if (_scrollController.hasClients) {
      offset = offset.clamp(0.0, _scrollController.position.maxScrollExtent);
      _scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 250),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // إجمالي العناصر = عدد الأقسام + 1 (زر الكل)
    final int totalItems = widget.categoryModel.length + 1;

    return SizedBox(
      height: 70.rH,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.rW),
        itemCount: totalItems,
        itemBuilder: (context, index) {
          // 📝 تحديد الاسم: إذا كان index 0 فالاسم "الكل"، وإلا نجلب اسم القسم مع إزاحة -1
          final String categoryName = index == 0
              ? 'الكل'
              : (widget.categoryModel[index - 1].name ?? '');

          return StoreCategoryItem(
            onTap: () => _onCategorySelected(index, context),
            isSelected: _selectedIndex == index,
            colorScheme: colorScheme,
            categoryName: categoryName,
            onDoubleTap: index == 0
                ? null
                : () {
                    final selectedCategory = widget.categoryModel[index - 1];
                    if (selectedCategory.categoryId != null) {
                      GoRouter.of(context).push(
                        AppPageName.CategoryDetailsPage,
                        extra: selectedCategory.categoryId!,
                      );
                    }
                  },
          );
        },
      ),
    );
  }
}
