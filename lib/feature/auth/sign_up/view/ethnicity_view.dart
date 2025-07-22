import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/auth/sign_up/view/select_your_gender_view.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';

class EthnicityScreen extends StatelessWidget {
  EthnicityScreen({super.key});

  final SignUpController controller = Get.put(SignUpController());

  final List<String> ethnicities = [
    "Asian",
    "Black or African American",
    "Hispanic or Latino",
    "White",
    "Native American",
    "Pacific Islander",
    "Other",
  ];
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
                      "Ethnicity",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Please enter your ethnicity to start",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "your journey with us!",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 55),
            // Dropdown for Ethnicity
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[700]!, width: 1.5),
              ),
              child: Obx(
                () => DropdownButton<String>(
                  value:
                      controller.ethnicity.value.isNotEmpty
                          ? controller.ethnicity.value
                          : null,
                  hint: Text(
                    "Select your ethnicity",
                    style: globalTextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  isExpanded: true,
                  dropdownColor: Colors.grey[900],
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                  underline: const SizedBox(),
                  style: globalTextStyle(color: Colors.white, fontSize: 14),
                  onChanged: (value) {
                    controller.ethnicity.value = value!;
                  },
                  items:
                      ethnicities.map((String ethnicity) {
                        return DropdownMenuItem<String>(
                          value: ethnicity,
                          child: Text(ethnicity),
                        );
                      }).toList(),
                ),
              ),
            ),
            const Spacer(),
            CustomButtonContainer(
              text: "Next",
              onTap: () {
                if (controller.ethnicity.value.isEmpty) {
                  EasyLoading.showError("Please select your ethnicity");
                } else {
                  Get.to(SelectYourGenderScreen());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
