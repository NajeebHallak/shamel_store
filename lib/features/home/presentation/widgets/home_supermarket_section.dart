import 'package:al_attrash/features/home/presentation/widgets/supermarket_category_item.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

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
          'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?w=200',
    },
    {
      'title': 'الدخان',
      'image':
          'https://images.unsplash.com/photo-1528319725582-ddc096101511?w=200',
    },
    {
      'title': 'الكوزمتك (العناية)',
      'image':
          'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=200',
    },
    {
      'title': 'المنظفات',
      'image':
          'https://images.unsplash.com/photo-1584820927498-cafe4c1eb603?w=200',
    },
    {
      'title': 'الاكلات الوطني',
      'image':
          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=200',
    },
    {
      'title': 'المشروبات الباردة',
      'image':
          'https://images.unsplash.com/photo-1499028344343-cd173ffc68a9?w=200',
    },
    {
      'title': 'الالبان والاجبان',
      'image':
          'https://images.unsplash.com/photo-1628088062854-d1870b4553da?w=200',
    },
    {
      'title': 'الاكلات الاجنبي',
      'image':
          'https://images.unsplash.com/photo-1582281273397-bbaf5617de8b?w=200',
    },
    {
      'title': 'اكياس البطاطا',
      'image':
          'https://images.unsplash.com/photo-1566478989037-e924e58b8599?w=200',
    },
    {
      'title': 'الغذائية',
      'image':
          'https://images.unsplash.com/photo-1542838132-92c53300491e?w=200',
    },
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
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppGap.h30,
        Padding(
          padding: Consts.kPadding,
          child: Text(
            '    تسوق من هنا   ',
            style: AppTextStyle.textStyleTitleBold(context),
          ),
        ),
        AppGap.h10,
        SizedBox(
          height: 125.rH, // تكبير المساحة قليلاً لتتسع للنص المتعدد الأسطر
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(
              horizontal: AppPaddings.screenPadding.horizontal / 2,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedIndex == index;

              return SupermarketCategoryItem(
                onTap: () => _onCategorySelected(index),
                isSelected: isSelected,
                colorScheme: colorScheme,
                category: _categories[index],
              );
            },
          ),
        ),
      ],
    );
  }
}
