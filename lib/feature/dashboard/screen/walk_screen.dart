import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:johnchen0213/feature/dashboard/controller/walk_controller.dart';


class WalkScreen extends StatelessWidget {
  final WalkController controller = Get.put(WalkController());

  WalkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Google Map background
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(33.5207, -86.8025), // Example location
              zoom: 14,
            ),
            zoomControlsEnabled: false,
            myLocationButtonEnabled: false,
          ),

          // Card with locations
          Positioned(
            top: 70,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Where are you from Start to End?",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Start location
                  Obx(
                    () => _buildLocationRow(
                      iconColor: const Color(0xFFBF7B3F),
                      text: controller.startLocation.value,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // End location
                  Obx(
                    () => _buildLocationRow(
                      iconColor: const Color(0xFFF4B04D),
                      text: controller.endLocation.value,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Center-right GPS button
          Positioned(
            right: 20,
            top: MediaQuery.of(context).size.height * 0.45,
            child: InkWell(
              onTap: () {
                // Handle GPS recenter
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.my_location, color: Colors.black54),
              ),
            ),
          ),

          // Bottom "Completed Walking" button
          Positioned(
            left: 20,
            right: 20,
            bottom: 40,
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => controller.completeWalk(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5C3C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Completed Walking",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationRow({required Color iconColor, required String text}) {
    return Row(
      children: [
        Icon(Icons.location_on, size: 18, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Icon(Icons.add, size: 18, color: Colors.black54),
      ],
    );
  }
}
