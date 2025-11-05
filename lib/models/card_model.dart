import 'package:travel_bali/resources/app_assets.dart';

class CardModel {
  final String title;
  final String detailImage;
  final String description;
  final String image;
  final double rating;
  final String category;
  final String price;
  final String country;
  final String reviews;
  bool isLiked; // added

  CardModel({
    required this.title,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
    required this.price,
    required this.country,
    required this.detailImage,
    required this.reviews,
    this.isLiked = false,
  });
}

List<CardModel> cardList = [
  CardModel(
    title: "Bali Temple",
    description:
        "An iconic temple surrounded by serene waters and lush greenery.",
    image: AppAssets.pic1,
    detailImage: AppAssets.pic1Detail,
    rating: 4.9,
    category: "Cultural Site",
    price: "120",
    country: "Indonesia",
    reviews: "234",
  ),
  CardModel(
    title: "Tokyo Tower",
    description:
        "A landmark observation tower offering panoramic city views and cafes.",
    image: AppAssets.pic3,
    detailImage: AppAssets.pic3Detail,
    rating: 4.7,
    category: "Landmark",
    price: "60",
    country: "Japan",
    reviews: "300",
  ),
  CardModel(
    title: "Eiffel Tower",
    description:
        "The most famous landmark in Paris offering stunning skyline views.",
    image: AppAssets.pic5,
    detailImage: AppAssets.pic5Detail,
    rating: 4.8,
    category: "Landmark",
    price: "150",
    country: "France",
    reviews: "189",
  ),
  CardModel(
    title: "Colosseum",
    description:
        "Ancient amphitheater in Rome known for its grand architecture and history.",
    image: AppAssets.pic7,
    detailImage: AppAssets.pic7Detail,
    rating: 4.6,
    category: "Historical Site",
    price: "90",
    country: "Italy",
    reviews: "215",
  ),
  CardModel(
    title: "Mount Batur",
    description:
        "A scenic active volcano offering sunrise hikes and breathtaking views.",
    image: AppAssets.pic2,
    detailImage: AppAssets.pic2Detail,
    rating: 4.5,
    category: "Nature",
    price: "80",
    country: "Indonesia",
    reviews: "142",
  ),
  CardModel(
    title: "Bamboo Grove",
    description:
        "A magical bamboo forest in Kyoto that offers peaceful walking paths.",
    image: AppAssets.pic4,
    detailImage: AppAssets.pic4Detail,
    rating: 4.4,
    category: "Nature",
    price: "50",
    country: "Japan",
    reviews: "178",
  ),
  CardModel(
    title: "Louvre Museum",
    description:
        "Home to thousands of artworks including the Mona Lisa and Venus de Milo.",
    image: AppAssets.pic6,
    detailImage: AppAssets.pic6Detail,
    rating: 4.3,
    category: "Museum",
    price: "130",
    country: "France",
    reviews: "290",
  ),
  CardModel(
    title: "Venice Canals",
    description:
        "Romantic waterways offering gondola rides and picturesque bridges.",
    image: AppAssets.pic8,
    detailImage: AppAssets.pic8Detail,
    rating: 4.2,
    category: "Attraction",
    price: "110",
    country: "Italy",
    reviews: "202",
  ),
];
