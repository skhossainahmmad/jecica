import 'package:get/get.dart';

class ProfileController extends GetxController {
  final String name = "Ethan Walker";
  final double rating = 4.9;
  final int reviewsCount = 120;
  final double distanceKm = 2;

  final services = [
    {"title": "Boarding", "price": "\$25/day"},
    {"title": "Walking", "price": "\$15/walk"},
    {"title": "Daycare", "price": "\$20/day"},
  ];

  final reviews = [
    {
      "name": "Emily Carter",
      "timeAgo": "2 weeks ago",
      "rating": 4,
      "review":
          "Great experience with Sarah! My dog, Max, had a fantastic time. Sarah sent regular updates and photos, which I really appreciated. Highly recommend!",
      "likes": 2,
      "dislikes": 0,
    },
  ];
}