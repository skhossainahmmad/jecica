
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/User%20flow/bottom_nav_bar/controller/bottom_navbar_controller.dart';
import 'package:johnchen0213/feature/dashboard/message/screen/message_list_screen.dart';
import 'package:johnchen0213/feature/dashboard/screen/walk_screen.dart';
import 'package:johnchen0213/feature/homeing/screen/user_home_screen.dart';
import 'package:johnchen0213/feature/profile/screen/profile_screen.dart';
import 'package:johnchen0213/feature/profile/screen/user_main_profile.dart';
import 'package:johnchen0213/feature/hossain/screen/boarding_screen.dart';  // <-- Adjust path as needed



class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  final BottomNavbarController controller = Get.put(BottomNavbarController());

  final List<Widget> pages = [
    HomeScreen(), // Assuming this is the home screen
    BoardingScreen(), // Assuming this is the discover page
    WalkScreen(), // Assuming this is the new post screen
    MessagesListScreen(), // Assuming this is the profile screen
    UserMainProfile(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Allows body to extend behind the floating nav bar
      body: Stack(
        children: [
          // Main page body
          Obx(() => pages[controller.currentIndex.value]),

          // Floating bottom nav bar
          Positioned(
            left: 30,
            right: 30,
            bottom: 30, // Adjust this to lift the nav bar above bottom edge
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50), // Fully rounded
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFFAF2FF), // Light gray background
                  borderRadius: BorderRadius.circular(60),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(
                      activeImage: "assets/icons/act_home.png",
                      passiveImage: "assets/icons/home.png",
                      index: 0,
                    ),
                    _buildNavItem(
                      activeImage: "assets/icons/act_user.png",
                      passiveImage: "assets/icons/user.png",
                      index: 1,
                    ),
                    _buildNavItem(
                      activeImage: "assets/icons/locate.png",
                      passiveImage: "assets/icons/locate.png",
                      index: 2,
                    ),
                    _buildNavItem(
                      activeImage: "assets/icons/act_chat.png",
                      passiveImage: "assets/icons/chat.png",
                      index: 3,
                    ),
                    _buildNavItem(
                      activeImage: "assets/icons/act_pro.png",
                      passiveImage: "assets/icons/pro.png",
                      index: 4,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required String activeImage,
    required String passiveImage,
    required int index,
  }) {
    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Obx(() {
        final isSelected = controller.currentIndex.value == index;
        return Image.asset(
          isSelected ? activeImage : passiveImage,
          height: 30,
          fit: BoxFit.contain,
        );
      }),
    );
  }
}