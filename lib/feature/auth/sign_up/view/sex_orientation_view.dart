import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';import '../../../../core/global_widegts/custom_button_container.dart';


import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';
import 'education_view.dart';


class SexView extends StatelessWidget {
  SexView({super.key});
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
                      "Sex orientation",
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
            // Selectable Containers
            // Selectable Containers
            Obx(
              () => Column(
                children: [
                  _buildSelectableContainer(
                    context,
                    "Boy",
                    Icons.male,
                    controller.sexOrientation.value == "Boy",
                    () => controller.sexOrientation.value = "Boy",
                  ),
                  const SizedBox(height: 20),
                  _buildSelectableContainer(
                    context,
                    "Girl",
                    Icons.female,
                    controller.sexOrientation.value == "Girl",
                    () => controller.sexOrientation.value = "Girl",
                  ),
                  const SizedBox(height: 20),
                  _buildSelectableBySexualContainer(
                    context,
                    "Bysexual",
                    "assets/icons/bySexual.png",
                    controller.sexOrientation.value == "Bysexual",
                    () => controller.sexOrientation.value = "Bysexual",
                  ),
                ],
              ),
            ),
            const Spacer(),
            CustomButtonContainer(
              text: "Next",
              onTap: () {
                if (controller.sexOrientation.value.isEmpty) {
                  EasyLoading.showError("Please select your sex orientation");
                } else {
                  Get.to(EducationView());
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectableContainer(
    BuildContext context,
    String label,
    IconData icon,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[800],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey[700]!,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.black : Colors.white),
            const SizedBox(width: 16),
            Text(
              label,
              style: globalTextStyle(
                color: isSelected ? Colors.black : Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectableBySexualContainer(
    BuildContext context,
    String label,
    String imagePath, // Path to the image
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[800],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey[700]!,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              width: 24, // Adjust width as needed
              height: 24, // Adjust height as needed
              color:
                  isSelected
                      ? Colors.black
                      : Colors.white, // Optional: color overlay
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: globalTextStyle(
                color: isSelected ? Colors.black : Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
