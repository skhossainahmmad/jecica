import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';
import 'favourite_foods.dart';

// class DistanceController extends GetxController {
//   var currentSliderValue = 50.0.obs; // Observable for slider value
// }

class DistanceView extends StatelessWidget {
  DistanceView({super.key});

  //final DistanceController controller = Get.put(DistanceController());
  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.only(left: 24, right: 24, top: 60, bottom: 50),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(Icons.arrow_back, color: Colors.white, size: 16),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Distance Location",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 55),
            // Slider
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Distance Preference",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Obx(
                      () => Text(
                        "${controller.distance.value} miles",
                        style: globalTextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                Obx(
                  () => Slider(
                    value: double.tryParse(controller.distance.value) ?? 0.0,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    label: "${controller.distance.value} km",
                    activeColor: Colors.white,
                    inactiveColor: Colors.grey,
                    onChanged: (double value) {
                      controller.distance.value = value.round().toString();
                    },
                  ),
                ),
              ],
            ),
            const Spacer(),
            CustomButtonContainer(
              text: "Next",
              onTap: () {
                if (controller.distance.value.isEmpty) {
                  EasyLoading.showError("Please set a distance preference");
                } else {
                  Get.to(() => FavouriteFoods());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
