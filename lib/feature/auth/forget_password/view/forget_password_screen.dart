import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/account%20text%20editing%20controller/account_text_editing_controller.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/global_widegts/custom_text_field.dart';
import '../../../../core/style/global_text_style.dart';
import '../../email_verification_code/view/email_verification_view.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});

  final AccountTextEditingController accountTextEditingController = Get.put(
    AccountTextEditingController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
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
                  child: Icon(Icons.arrow_back, color: Color(0xFF11104A), size: 16),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Forgot Password",
                      style: globalTextStyle(
                        color: Color(0xFF11104A),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4), // Added spacing for better readability
                    SizedBox(
                      width:
                          MediaQuery.of(context).size.width *
                          0.7, // Restrict width to force wrapping
                      child: Text(
                        "Enter your email and we'll send you a confirmation code to get started!",
                        style: globalTextStyle(
                          color: Color(0xFF7C7E93),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        softWrap: true, // Enables text wrapping
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 55),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Email",
                style: globalTextStyle(
                  color: const Color(0xFF11104A),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10,),
            CustomTextField(
              controller: accountTextEditingController.email,
              hintText: "example@yourdomain.com",
            ),
            const Spacer(),
            CustomButtonContainer(
              buttonColor:Color(0xFF995C2D),
              textColor: Color(0xFFFFFFFF),
              text: "Continue",
              onTap: () {
                Get.to(EmailVerificationView());
              },
            ),
          ],
        ),
      ),
    );
  }
}
