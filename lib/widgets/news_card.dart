import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mobile_app/config/base_config.dart';
import 'package:mobile_app/controller/common_controller.dart';
import 'package:mobile_app/utils/constants/i18_key_constants.dart';
import 'package:mobile_app/widgets/big_text.dart';
import 'package:mobile_app/widgets/small_text.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

/// Banner card — only shows the banner image + banner page indicator.
/// Kept as StatelessWidget so it never holds news-timer state.
class NewsCard extends StatelessWidget {
  const NewsCard({
    super.key,
    required this.img,
    required this.orientation,
    required this.pageController,
  });

  final String img;
  final Orientation orientation;
  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Container(
            height: 130.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.asset(
                img,
                width: Get.width,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SmoothPageIndicator(
          controller: pageController,
          count: BaseConfig.APP_HOME_BANNERS.split(',').length,
          effect: ExpandingDotsEffect(
            dotHeight: 6.h,
            dotWidth: orientation == Orientation.portrait ? 6.w : 3.w,
            expansionFactor: 2,
            spacing: 4.w,
            activeDotColor: BaseConfig.appThemeColor1,
            dotColor: BaseConfig.dotGrayColor,
          ),
        ),
      ],
    );
  }
}

/// "What's New" carousel — lives OUTSIDE the banner PageView so its state
/// (timer + current page) persists across banner changes.
class NewsItemsSection extends StatefulWidget {
  const NewsItemsSection({super.key, required this.orientation});

  final Orientation orientation;

  @override
  State<NewsItemsSection> createState() => _NewsItemsSectionState();
}

class _NewsItemsSectionState extends State<NewsItemsSection> {
  late PageController _newsPageController;
  int _currentNewsPage = 0;
  Timer? _newsTimer;

  static final List<String> _newsKeys = [
    i18.common.NEWS_ITEM_1,
    i18.common.NEWS_ITEM_2,
    i18.common.NEWS_ITEM_3,
    i18.common.NEWS_ITEM_4,
    i18.common.NEWS_ITEM_5,
    i18.common.NEWS_ITEM_6,
  ];

  @override
  void initState() {
    super.initState();
    _newsPageController = PageController(initialPage: 0, viewportFraction: 1);
    _startNewsAutoPlay();
  }

  void _startNewsAutoPlay() {
    _newsTimer?.cancel();
    _newsTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!_newsPageController.hasClients) return;
      _currentNewsPage = (_currentNewsPage + 1) % _newsKeys.length;
      _newsPageController.animateToPage(
        _currentNewsPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _newsTimer?.cancel();
    _newsPageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.orientation;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InterText(
          text: "What's New",
          fontWeight: FontWeight.w800,
          size: o == Orientation.portrait ? 13.sp : 6.sp,
          color: BaseConfig.textColor2,
        ),
        SizedBox(height: 8.h),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: Column(
              children: [
                SizedBox(
                  height: o == Orientation.portrait ? 60.h : 140.h,
                  child: PageView.builder(
                    controller: _newsPageController,
                    itemCount: _newsKeys.length,
                    onPageChanged: (index) {
                      _currentNewsPage = index;
                    },
                    itemBuilder: (context, index) {
                      final text = getLocalizedString(_newsKeys[index]);
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 2.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 4.h, right: 8.w),
                              child: Icon(
                                Icons.circle,
                                size: 6,
                                color: BaseConfig.appThemeColor1,
                              ),
                            ),
                            Expanded(
                              child: SmallText(
                                text: text,
                                size: o == Orientation.portrait ? 13.sp : 6.sp,
                                color: BaseConfig.textColor,
                                maxLine: 4,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 8.h),
                SmoothPageIndicator(
                  controller: _newsPageController,
                  count: _newsKeys.length,
                  effect: ExpandingDotsEffect(
                    dotHeight: 5.h,
                    dotWidth: o == Orientation.portrait ? 5.w : 3.w,
                    expansionFactor: 2,
                    spacing: 4.w,
                    activeDotColor: BaseConfig.appThemeColor1,
                    dotColor: BaseConfig.dotGrayColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
