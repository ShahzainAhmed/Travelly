// ignore_for_file: deprecated_member_use

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:travelly/models/card_model.dart';
import 'package:travelly/resources/app_assets.dart';
import 'package:travelly/resources/app_colors.dart';
import 'package:travelly/resources/app_typography.dart';
import 'package:travelly/routes/app_routes.dart';
import 'package:travelly/view/home/widgets/categories_tabbar.dart';
import 'package:travelly/view/home/widgets/search_bar.dart';
import 'package:travelly/view/home/widgets/swipe_cards.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  CardModel? currentCard;
  bool animate = true;

  @override
// Add a helper method to calculate staggered delays
  Duration _staggeredDelay(int index, {int baseDelay = 150, int step = 100}) {
    return Duration(milliseconds: baseDelay + (index * step));
  }

  @override
  Widget build(BuildContext context) {
    // You can keep the cards logic as it is
    List<Widget> cards = cardList.asMap().entries.map((entry) {
      int index = entry.key;

      CardModel card = entry.value;
      return SwipeCards(
        reviews: card.reviews,
        country: card.country,
        rating: card.rating,
        title: card.title,
        image: card.image,
        price: card.price,
        isLiked: card.isLiked,
        onLikeToggle: (bool newValue) {
          setState(() {
            cardList[index].isLiked = newValue;
          });
        },
        onTap: () {
          setState(() {
            currentCard = cardList[index];
          });
          Get.toNamed(AppRoutes.detailScreen, arguments: card);
        },
      );
    }).toList();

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
                      FadeInUp(
                        animate: animate,
                        delay: _staggeredDelay(0),
                        duration: const Duration(milliseconds: 700),
                        child: Text(
                          "Hello, Shahzain",
                          style: AppTypography.interExtraBold(18),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      FadeInUp(
                        animate: animate,
                        delay: _staggeredDelay(1),
                        duration: const Duration(milliseconds: 700),
                        child: Text(
                          "Welcome to Travelly",
                          style: AppTypography.interMedium(12)
                              .copyWith(color: AppColors.kGreyColor),
                        ),
                      ),
                    ],
                  ),
                  FadeInUp(
                    animate: animate,
                    delay: _staggeredDelay(2),
                    duration: const Duration(milliseconds: 700),
                    child: Container(
                      height: 40.h,
                      width: 40.h,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.kBlackColor.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ],
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(AppAssets.profilePic),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 20.h),
            FadeInUp(
              animate: animate,
              delay: _staggeredDelay(3),
              duration: const Duration(milliseconds: 700),
              child: SearchbarWidget(),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: FadeInUp(
                animate: animate,
                delay: _staggeredDelay(4),
                duration: const Duration(milliseconds: 700),
                child: Text("Explore new horizons!",
                    style: AppTypography.interBold(18)),
              ),
            ),
            SizedBox(height: 10.h),
            FadeInUp(
              animate: animate,
              delay: _staggeredDelay(5),
              duration: const Duration(milliseconds: 700),
              child: CategoriesTabbar(),
            ),
            Flexible(
              child: FadeInUp(
                animate: animate,
                delay: _staggeredDelay(6),
                duration: const Duration(milliseconds: 700),
                child: CardSwiper(
                  backCardOffset: const Offset(0, 0),
                  numberOfCardsDisplayed: cards.length,
                  cardsCount: cards.length,
                  onSwipe: (previousIndex, currentIndex, direction) {
                    if (currentIndex != null &&
                        currentIndex < cardList.length) {
                      setState(() {
                        currentIndex = currentIndex;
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
            ),
          ],
        ),
      ),
    );
  }
}
