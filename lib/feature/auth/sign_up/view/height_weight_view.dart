import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/auth/sign_up/view/sex_orientation_view.dart';
import 'package:numberpicker/numberpicker.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';

class HeightWeightView extends StatelessWidget {
  HeightWeightView({super.key});

  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.only(left: 24, right: 24, top: 60, bottom: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                      "Height and weight",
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

            // CustomTextField(
            //   controller: controller.heightController,
            //   hintText: "height",
            // ),
            // SizedBox(
            //   height: 20,
            // ),
            // CustomTextField(
            //   controller: controller.weightController,
            //   hintText: "weight",
            // ),
            Text(
              "Height",
              style: globalTextStyle(color: Colors.white, fontSize: 16),
            ),

            SizedBox(height: 10),

            // Number Picker
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white),
              ),
              child: Row(
                children: [
                  Obx(
                    () => DecimalNumberPicker(
                      minValue: 0,
                      maxValue: 100,
                      decimalPlaces: 2,
                      value: controller.selectedNumber.value,
                      onChanged: (value) => controller.updateNumber(value),
                      textStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ), // Non-selected text
                      selectedTextStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  // Unit Selector
                  Obx(
                    () => DropdownButton<String>(
                      value: controller.selectedUnit.value,
                      items:
                          controller.units
                              .map(
                                (unit) => DropdownMenuItem(
                                  value: unit,
                                  child: Text(
                                    unit,
                                    style: TextStyle(
                                      color: Colors.white,
                                    ), // Dropdown menu item text
                                  ),
                                ),
                              )
                              .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          controller.updateUnit(value);
                        }
                      },
                      dropdownColor:
                          Colors.black, // Background color of the dropdown menu
                      iconEnabledColor: Colors.white, // Dropdown icon color
                      style: TextStyle(
                        color: Colors.white,
                      ), // Text style for the selected item
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Display the result
            Obx(
              () => Text(
                'Selected height: ${controller.resultString}',
                style: globalTextStyle(color: Colors.white, fontSize: 14),
              ),
            ),

            SizedBox(height: 30),
            Text(
              "Weight",
              style: globalTextStyle(color: Colors.white, fontSize: 16),
            ),
            SizedBox(height: 10),
            // Number Picker
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white),
              ),
              child: Row(
                children: [
                  Obx(
                    () => DecimalNumberPicker(
                      minValue: 0,
                      maxValue: 100,
                      decimalPlaces: 2,
                      value: controller.selectedWeight.value,
                      onChanged: (value) => controller.updateWeight(value),
                      textStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ), // Non-selected text
                      selectedTextStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  // Unit Selector
                  Obx(
                    () => DropdownButton<String>(
                      value: controller.selectedUnitWeight.value,
                      items:
                          controller.weightUnits
                              .map(
                                (unit) => DropdownMenuItem(
                                  value: unit,
                                  child: Text(
                                    unit,
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              )
                              .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          controller.updateWeightUnit(value);
                        }
                      },
                      dropdownColor: Colors.black,
                      iconEnabledColor: Colors.white,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Display the result
            Obx(
              () => Text(
                'Selected Weight: ${controller.resultWeightString}',
                style: globalTextStyle(color: Colors.white, fontSize: 14),
              ),
            ),

            const Spacer(),
            CustomButtonContainer(
              text: "Next",
              onTap: () {
                if (controller.resultString.isEmpty &&
                    controller.resultWeightString.isEmpty) {
                  EasyLoading.showError("Please select your height and weight");
                } else {
                  Get.to(SexView());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
