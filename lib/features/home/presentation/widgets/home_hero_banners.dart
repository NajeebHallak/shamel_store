import 'package:al_attrash/features/home/presentation/widgets/banner_indicator.dart';
import 'package:al_attrash/features/home/presentation/widgets/image_branch_slide.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class HomeHeroBanners extends StatefulWidget {
  const HomeHeroBanners({super.key});

  @override
  State<HomeHeroBanners> createState() => _HomeHeroBannersState();
}

class _HomeHeroBannersState extends State<HomeHeroBanners> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.rH,
      width: double.infinity,
      margin: Consts.kPadding,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: 3,
            itemBuilder: (context, index) {
              return const ImageBranchSlide(
                urlImage: 'assets/images/gg-canned-goods.jpg',
              );
            },
          ),
          // مؤشر السلايدر (Dots Indicator)
          Positioned(
            bottom: 12.rH,
            child: BannerIndicator(currentIndex: _currentIndex),
          ),
        ],
      ),
    );
  }
}
