import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/const/navbar_image.dart';
import '../../massages/screen/user_massages_screen.dart';
import '../../profile/screen/user_profile_screen.dart';
import '../../track/screen/user_track_screen.dart';
import '../../user home/screen/user_home_screen.dart';
import '../controller/bottom_navbar_controller.dart';

class UserFlowBottomNavbar extends StatelessWidget {
  UserFlowBottomNavbar({super.key});

  final BottomNavbarController controller = Get.put(BottomNavbarController());

  final List<Widget> pages = [
    UserHomeScreen(),
    UserMassagesScreen(),
    UserTrackScreen(),
    UserProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.transparent, // Ensure the scaffold background is transparent
      extendBody:
          true, // Extend body to allow content to overlap the transparent parts
      body: Obx(() => pages[controller.currentIndex.value]),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
        child: Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 17, 17, 17),
            //color: Color(0xFFBFBFBF1A).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(200.0),
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.black.withOpacity(0.1),
            //     blurRadius: 10,
            //     offset: const Offset(0, 4),
            //   ),
            // ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  passiveImage: NavBarImages.actHome,
                  activeImage: NavBarImages.passHome,
                  index: 0,
                ),
                _buildNavItem(
                  passiveImage: NavBarImages.actfriends,
                  activeImage: NavBarImages.passfriends,
                  index: 1,
                ),
                _buildNavItem(
                  passiveImage: NavBarImages.actlocation,
                  activeImage: NavBarImages.passlocation,
                  index: 2,
                ),
                _buildNavItem(
                  passiveImage: NavBarImages.actProfile,
                  activeImage: NavBarImages.passiveProfile,
                  index: 3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String activeImage,
    required String passiveImage,
    required int index,
  }) {
    return GestureDetector(
      onTap: () {
        controller.changeIndex(index);
      },
      child: Obx(() {
        final isSelected = controller.currentIndex.value == index;
        return Image.asset(isSelected ? activeImage : passiveImage, height: 67);
      }),
    );
  }
}

