import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeSupermarketSection extends StatefulWidget {
  const HomeSupermarketSection({super.key});

  @override
  State<HomeSupermarketSection> createState() => _HomeSupermarketSectionState();
}

class _HomeSupermarketSectionState extends State<HomeSupermarketSection> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  final List<Map<String, String>> _categories = [
    {
      'title': 'ماكينة الاسبريسو',
      'image':
          'assets/images/Banner_crema-scaled_4791571d-b6c3-45b1-9a85-a1e17a9dc6a3.webp',
    },
    {'title': 'الدخان', 'image': 'assets/images/images (1).jpg'},
    {'title': 'الكوزمتك (العناية)', 'image': 'assets/images/images (1).jpg'},
    {
      'title': 'المنظفات',
      'image': 'assets/images/3c3f8239-e1e2-42bc-802e-fc1790663166.webp',
    },
    {'title': 'الاكلات الوطني', 'image': 'assets/images/images.jpg'},
    {'title': 'المشروبات الباردة', 'image': 'assets/images/images.jpg'},
    {'title': 'الالبان والاجبان', 'image': 'assets/images/Stop&Shop.jpg'},
    {
      'title': 'الاكلات الاجنبي',
      'image': 'assets/images/SNUK-about-story-4.jpg', // صورة شوكولاتة/سنيكرز
    },
    {'title': 'اكياس البطاطا', 'image': 'assets/images/SNUK-about-story-4.jpg'},
    {'title': 'الغذائية', 'image': 'assets/images/gg-canned-goods.jpg'},
  ];
  void _onCategorySelected(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // حساب المسافة لوضع العنصر في المنتصف تقريباً
    double itemWidth = 86.rW; // العرض التقريبي للعنصر
    double screenWidth = MediaQuery.of(context).size.width;
    double offset = (index * itemWidth) - (screenWidth / 2) + (itemWidth / 2);

    // منع تجاوز حدود السكرول المسموحة
    if (_scrollController.hasClients) {
      offset = offset.clamp(0.0, _scrollController.position.maxScrollExtent);
      _scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
    // BlocProvider.of<MainLayoutCubit>(context).onChangePage(1);
    BlocProvider.of<MainLayoutCubit>(context).emitChangePage(1);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppGap.h32,
        Padding(
          padding: Consts.kPadding,
          child: Text(
            'اختر القسم للتسوق',
            style: AppTextStyle.textStyleTitleBold(context),
          ),
        ),
        AppGap.h10,
        SizedBox(
          height: 125.rH, // تكبير المساحة قليلاً لتتسع للنص المتعدد الأسطر
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.rW),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedIndex == index;
              return null;

              // return SupermarketCategoryItem(
              //   onTap: () => _onCategorySelected(index),
              //   isSelected: isSelected,
              //   colorScheme: colorScheme,
              //   category: _categories[index],
              // );
            },
          ),
        ),
      ],
    );
  }
}
