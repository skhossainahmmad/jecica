import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/auth/sign_up/view/terms_and_condition_view.dart';
import '../../../../core/const/image_path.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';

class LocationView extends StatelessWidget {
  LocationView({super.key});
  final SignUpController controller = Get.put(SignUpController());

  Future<void> _handleLocationAccess() async {
    try {
      // Check if permission is granted
      LocationPermission permission = await Geolocator.checkPermission();
      EasyLoading.show(status: "Getting Location...");
      if (permission == LocationPermission.denied) {
        // Request permission if not granted
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          // Show snackbar if user denies permission
          // Get.snackbar(
          //   "Permission Denied",
          //   "Location permission is required to continue.",
          //   snackPosition: SnackPosition.BOTTOM,
          // );
          EasyLoading.showError("Permission Denied");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // Handle if user has permanently denied permissions
        // Get.snackbar(
        //   "Permission Permanently Denied",
        //   "Please enable location permissions in app settings.",
        //   snackPosition: SnackPosition.BOTTOM,
        // );
        EasyLoading.showError("Permission Permanently Denied");
        return;
      }

      // If permission is granted, fetch current location
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Send location to the controller
      controller.setLocation(position.latitude, position.longitude);

      // Print latitude and longitude for debugging
      if (kDebugMode) {
        print(
          "Latitude: ${position.latitude}, Longitude: ${position.longitude}",
        );
      }

      // Navigate to the next screen
      Get.to(TermsAndConditionView());
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching location: $e");
      }
      // Get.snackbar(
      //   "Location Error",
      //   "Unable to fetch location. Please enable GPS and try again.",
      //   snackPosition: SnackPosition.BOTTOM,
      // );
      EasyLoading.showError("Location error $e");
    } finally {
      EasyLoading.dismiss();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.only(
          left: 24,
          right: 24,
          top: 60,
          bottom: 50,
        ),
        child: Column(
          children: [
            // Header with Back Button and Title
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  "Location",
                  style: globalTextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 200),

            // Center Image
            Center(
              child: Image.asset(
                ImagePath.location,
                fit: BoxFit.cover,
                height: 200,
              ),
            ),
            const SizedBox(height: 30),

            // Location Text Details
            Column(
              children: [
                Text(
                  "Need Your Location",
                  style: globalTextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Please give us access to your",
                  style: globalTextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "GPS location",
                  style: globalTextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const Spacer(),

            // Allow Location Button
            CustomButtonContainer(
              text: "Allow Location Access",
              onTap: () async {
                await _handleLocationAccess();
              },
            ),
          ],
        ),
      ),
    );
  }
}
