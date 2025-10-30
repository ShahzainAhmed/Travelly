import 'package:travel_bali/resources/app_assets.dart';

class CardModel {
  final String title;
  final String description;
  final String image;
  final double rating;
  final String category;
  final String price;

  CardModel({
    required this.title,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
    required this.price,
  });
}

List<CardModel> cardList = [
  CardModel(
    title: "Burj Khalifa",
    description:
        "The tallest building in the world with 360° views and fine dining.",
    image: AppAssets.pic1,
    rating: 4.8,
    category: "Landmark",
    price: "159",
  ),
  CardModel(
    title: "The Dubai Mall",
    description:
        "One of the largest malls, with luxury shops, aquarium, and ice rink.",
    image: AppAssets.pic1,
    rating: 4.7,
    category: "Shopping",
    price: "159",
  ),
  CardModel(
    title: "Dubai Frame",
    description:
        "A landmark linking old and new Dubai, with a glass walkway view.",
    image: AppAssets.pic1,
    rating: 4.6,
    category: "Landmark",
    price: "48",
  ),
  CardModel(
    title: "Miracle Garden",
    description:
        "A stunning garden with millions of flowers arranged in patterns.",
    image: AppAssets.pic1,
    rating: 4.7,
    category: "Garden",
    price: "100",
  ),
  CardModel(
    title: "Burj Al Arab",
    description:
        "Iconic seven-star hotel on an artificial island with sail-shaped design.",
    image: AppAssets.pic1,
    rating: 4.9,
    category: "Luxury Hotel",
    price: "159",
  ),
  CardModel(
    title: "Museum of Future",
    description:
        "Showcases futuristic concepts, tech, and immersive exhibitions.",
    image: AppAssets.pic1,
    rating: 4.8,
    category: "Museum",
    price: "169",
  ),
  CardModel(
    title: "Dubai Aquarium",
    description:
        "Underwater world with sharks, rays, and walk-through tunnels.",
    image: AppAssets.pic1,
    rating: 4.6,
    category: "Attraction",
    price: "199",
  ),
];
