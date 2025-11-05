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
import 'package:travel_bali/view/home/widgets/categories_tabbar.dart';
import 'package:travel_bali/view/home/widgets/search_bar.dart';
import 'package:travel_bali/view/home/widgets/swipe_cards.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  CardModel? currentCard;

  @override
  Widget build(BuildContext context) {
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
                      Text(
                        "Hello, Shahzain",
                        style: AppTypography.interExtraBold(18),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "Welcome to Travelly",
                        style: AppTypography.interMedium(12)
                            .copyWith(color: AppColors.kGreyColor),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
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
                      )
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
            CategoriesTabbar(),
            Flexible(
              child: CardSwiper(
                backCardOffset: const Offset(0, 0),
                numberOfCardsDisplayed: cards.length,
                cardsCount: cards.length,
                onSwipe: (previousIndex, currentIndex, direction) {
                  if (currentIndex != null && currentIndex < cardList.length) {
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
          ],
        ),
      ),
    );
  }
}
