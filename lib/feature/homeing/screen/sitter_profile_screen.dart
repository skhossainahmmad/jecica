import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/homeing/controller/sitter_profile_controller.dart';
import 'package:johnchen0213/feature/hossain/screen/select_date_screen.dart';
import 'package:johnchen0213/feature/hossain/screen/select_pet_screen.dart';

import '../widgets/service_rate_tile.dart';
import '../widgets/review_card.dart';

class SitterProfileScreen extends StatelessWidget {
  const SitterProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: const Color(0xFFFCEED3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_back)),
              const SizedBox(height: 8),

              // Profile Info
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(
                        "assets/images/ethan_walker.png",
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      controller.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${controller.rating} • ${controller.reviewsCount} reviews • ${controller.distanceKm} km away",
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              Text(
                "Services & Reates",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
              ),

              const Divider(),
              Row(
                spacing: 50,
                children: controller.services
                    .map(
                      (s) => ServiceRateTile(
                        title: s["title"]!,
                        price: s["price"]!,
                      ),
                    )
                    .toList(),
              ),
              const Divider(endIndent: 320),

              Text("Daycare"),
              Text("\$ 20/day"),

              const SizedBox(height: 20),

              // Availability
              const Text(
                "Availability",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                readOnly: true, // prevent typing
                decoration: InputDecoration(
                  hintText: "Select your date",
                  hintStyle: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                  filled: true,
                  fillColor: Colors.white, // White background
                  suffixIcon: const Icon(
                    Icons.calendar_today_outlined,
                    color: Colors.black,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFF8B5E3C), // Brown border
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFF8B5E3C), // Keep same color on focus
                      width: 1.2,
                    ),
                  ),
                ),
                onTap: () {
                  Get.to(() => SelectDateTimeScreen());
                },
              ),

              const SizedBox(height: 20),

              // Reviews
              const Text(
                "Reviews",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ReviewCard(
                name: controller.reviews[0]["name"] as String,
                timeAgo: controller.reviews[0]["timeAgo"] as String,
                rating: controller.reviews[0]["rating"] as int,
                review: controller.reviews[0]["review"] as String,
                likes: controller.reviews[0]["likes"] as int,
                dislikes: controller.reviews[0]["dislikes"] as int,
              ),

              const SizedBox(height: 20),

              // Book Now Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF4A261),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Get.to(() => SelectPetScreen());
                  },
                  child: const Text(
                    "Book Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
