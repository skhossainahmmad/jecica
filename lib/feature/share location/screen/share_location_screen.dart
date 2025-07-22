import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/global_widegts/custom_button_container.dart';
import '../../../core/style/global_text_style.dart';
import '../../User flow/profile/screen/user_profile_create_screen.dart';

class ShareLocationScreen extends StatelessWidget {
  ShareLocationScreen({super.key});

  final LatLng _center = const LatLng(23.8103, 90.4125);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 60, bottom: 50),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => Get.back(),
                  child: const Icon(Icons.arrow_back, color: Color(0xFF11104A), size: 16),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Share your location with us",
                        style: globalTextStyle(
                          color: const Color(0xFF11104A),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Please enter your location or allow location access.",
                        softWrap: true,
                        style: globalTextStyle(
                          color: const Color(0xFF7C7E93),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),

            // Map container
            SizedBox(
              width: 327,
              height: 150,
              child: GoogleMap(
                onMapCreated: (controller) {
                  // Optional: Save controller with GetX or use for camera updates
                },
                initialCameraPosition: CameraPosition(
                  target: _center,
                  zoom: 12.0,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId("center"),
                    position: _center,
                    infoWindow: InfoWindow(title: "Dhaka"),
                  ),
                },
              ),
            ),
            const Spacer(),
            CustomButtonContainer(
              buttonColor: const Color(0xFF995C2D),
              textColor: Colors.white,
              text: "Allow",
              onTap: () {
                // Handle location permission here
              },
            ),
            const SizedBox(height: 10),
            CustomButtonContainer(
              buttonColor: const Color(0xFFF0BB78),
              textColor: Colors.white,
              text: "Verify",
              onTap: () {
                Get.to(CreatePetProfileScreen());
                // Handle verify action here
              },
            ),
          ],
        ),
      ),
    );
  }
}
