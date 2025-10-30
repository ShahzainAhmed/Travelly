// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:travel_bali/models/card_model.dart';
import 'package:travel_bali/resources/app_assets.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';
import 'package:travel_bali/routes/app_routes.dart';
import 'package:travel_bali/view/home/widgets/search_bar.dart';
import 'package:travel_bali/view/home/widgets/swipe_cards.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> cards = cardList
        .map((card) => SwipeCards(
              image: card.image,
              price: card.price,
              onTap: () {
                Get.toNamed(AppRoutes.detailScreen, arguments: card);
              },
            ))
        .toList();
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 60.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello, Shahzain",
                        style: AppTypography.interExtraBold(18),
                      ),
                      Text(
                        "Welcome to Bali",
                        style: AppTypography.interMedium(15)
                            .copyWith(color: AppColors.kGreyColor),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 24.r,
                        backgroundImage: const AssetImage(AppAssets.profilePic),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 20.h),
            SearchbarWidget(),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text("Explore new horizons!",
                  style: AppTypography.interBold(18)),
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 28.h,
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(width: 10.w),
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                      color: AppColors.kBlackColor,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Center(
                      child: Text(
                        "Asia",
                        style: AppTypography.interMedium(12)
                            .copyWith(color: AppColors.kWhiteColor),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20.h),
            Flexible(
              child: CardSwiper(
                backCardOffset: const Offset(0, 0),
                numberOfCardsDisplayed: cards.length,
                cardsCount: cards.length,
                onSwipe: (previousIndex, currentIndex, direction) {
                  if (currentIndex != null && currentIndex < cardList.length) {
                    setState(() {
                      _currentIndex = currentIndex;
                    });
                  }
                  return true;
                },
                cardBuilder: (
                  context,
                  index,
                  horizontalOffsetPercentage,
                  verticalOffsetPercentage,
                ) {
                  return cards[index];
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
