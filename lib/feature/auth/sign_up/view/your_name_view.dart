import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/global_widegts/custom_text_field.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';
import 'ethnicity_view.dart';

class YourNameScreen extends StatelessWidget {
  YourNameScreen({super.key});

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
                      "Your Name",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      width:
                          MediaQuery.of(context).size.width *
                          0.75, // Set a specific width
                      child: Text(
                        "Please enter your name to start your journey with us!",
                        style: globalTextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: null, // Allow unlimited lines
                        overflow:
                            TextOverflow
                                .visible, // Allow text to overflow visibly
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 55),
            CustomTextField(
              controller: controller.fullNameController,
              hintText: "Enter your full  name",
              prefixIcon: Image.asset(IconsPath.user, width: 17),
            ),
            const Spacer(),
            CustomButtonContainer(
              text: "Next",
              onTap: () {
                if (controller.fullNameController.text.isEmpty) {
                  EasyLoading.showError("Please enter your name");
                } else {
                  Get.to(EthnicityScreen());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
