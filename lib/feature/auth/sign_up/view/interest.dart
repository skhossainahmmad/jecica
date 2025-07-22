import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';


import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';
import 'distance_view.dart';

class Interest extends StatelessWidget {
  Interest({super.key});

  final SignUpController controller = Get.put(SignUpController());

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
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Select your interests",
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
            const SizedBox(height: 55),
            Expanded(
              child: Obx(
                () => SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 12.0,
                          runSpacing: 8.0,
                          children:
                              controller.interestitems
                                  .map(
                                    (trait) => GestureDetector(
                                      onTap:
                                          () =>
                                              controller.interestToggle(trait),
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: DottedBorder(
                                          borderType: BorderType.RRect,
                                          radius: const Radius.circular(20),
                                          borderPadding: EdgeInsets.zero,
                                          color: Colors.white,
                                          strokeWidth: 1,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  controller.selectedinterest
                                                          .contains(trait)
                                                      ? Colors.white
                                                      : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              trait.text,
                                              style: globalTextStyle(
                                                color:
                                                    controller.selectedinterest
                                                            .contains(trait)
                                                        ? Colors.black
                                                        : Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: CustomButtonContainer(
                text: "Next",
                onTap: () {
                  if (controller.selectedinterest.isEmpty) {
                    EasyLoading.showError(
                      "Please select at least one interest",
                    );
                  } else {
                    // Navigate to the next screen
                    Get.to(() => DistanceView());
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
