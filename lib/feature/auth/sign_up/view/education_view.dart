import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/global_widegts/custom_text_field.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';
import 'interest.dart';


class EducationView extends StatelessWidget {
  EducationView({super.key});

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
                      "Education",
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
            CustomTextField(
              controller: controller.educationcontroller,
              hintText: "Write your institute name",
            ),
            const Spacer(),
            CustomButtonContainer(
              text: "Next",
              onTap: () {
                if (controller.educationcontroller.text.isEmpty) {
                  EasyLoading.showError("Please enter your name");
                } else {
                  //Get.to(EthnicityScreen());
                  Get.to(() => Interest());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
