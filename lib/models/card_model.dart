import 'package:travel_bali/resources/app_assets.dart';

class CardModel {
  final String title;
  final String description;
  final String image;
  final double rating;
  final String category;
  final String price;
  final String country;

  CardModel({
    required this.title,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
    required this.price,
    required this.country,
  });
}

List<CardModel> cardList = [
  // Indonesia
  CardModel(
    title: "Bali Temple",
    description:
        "An iconic temple surrounded by serene waters and lush greenery.",
    image: AppAssets.pic1,
    rating: 4.9,
    category: "Cultural Site",
    price: "120",
    country: "Indonesia",
  ),
  CardModel(
    title: "Mount Batur",
    description:
        "A scenic active volcano offering sunrise hikes and breathtaking views.",
    image: AppAssets.pic2,
    rating: 4.8,
    category: "Nature",
    price: "80",
    country: "Indonesia",
  ),

  // Japan
  CardModel(
    title: "Tokyo Tower",
    description:
        "A landmark observation tower offering panoramic city views and cafes.",
    image: AppAssets.pic1,
    rating: 4.7,
    category: "Landmark",
    price: "60",
    country: "Japan",
  ),
  CardModel(
    title: "Arashiyama Bamboo Grove",
    description:
        "A magical bamboo forest in Kyoto that offers peaceful walking paths.",
    image: AppAssets.pic1,
    rating: 4.8,
    category: "Nature",
    price: "50",
    country: "Japan",
  ),

  // France
  CardModel(
    title: "Eiffel Tower",
    description:
        "The most famous landmark in Paris offering stunning skyline views.",
    image: AppAssets.pic1,
    rating: 4.9,
    category: "Landmark",
    price: "150",
    country: "France",
  ),
  CardModel(
    title: "Louvre Museum",
    description:
        "Home to thousands of artworks including the Mona Lisa and Venus de Milo.",
    image: AppAssets.pic1,
    rating: 4.9,
    category: "Museum",
    price: "130",
    country: "France",
  ),

  // UAE
  CardModel(
    title: "Burj Khalifa",
    description:
        "The tallest building in the world with 360° views and fine dining.",
    image: AppAssets.pic1,
    rating: 4.8,
    category: "Landmark",
    price: "159",
    country: "United Arab Emirates",
  ),
  CardModel(
    title: "Dubai Miracle Garden",
    description:
        "A stunning floral garden with colorful sculptures made entirely of flowers.",
    image: AppAssets.pic1,
    rating: 4.7,
    category: "Garden",
    price: "100",
    country: "United Arab Emirates",
  ),

  // Italy
  CardModel(
    title: "Colosseum",
    description:
        "Ancient amphitheater in Rome known for its grand architecture and history.",
    image: AppAssets.pic1,
    rating: 4.8,
    category: "Historical Site",
    price: "90",
    country: "Italy",
  ),
  CardModel(
    title: "Venice Canals",
    description:
        "Romantic waterways offering gondola rides and picturesque bridges.",
    image: AppAssets.pic1,
    rating: 4.9,
    category: "Attraction",
    price: "110",
    country: "Italy",
  ),
];
