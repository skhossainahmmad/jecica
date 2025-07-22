import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../../change_password/view/change_password_view.dart';
import '../controller/email_verification_controller.dart';

class EmailVerificationView extends StatelessWidget {
  EmailVerificationView({super.key});
  final EmailVerificationController controller = Get.put(EmailVerificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 60, bottom: 50),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => Get.back(),
                  child: const Icon(Icons.arrow_back, color: Color(0xFF11104A), size: 16),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Verification Code",
                        style: globalTextStyle(
                          color: const Color(0xFF11104A),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "An OTP has been sent to ${controller.email ?? 'your email'}.",
                        style: globalTextStyle(
                          color: const Color(0xFF7C7E93),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            OtpTextField(
              numberOfFields: 4,
              borderColor: Colors.white,
              fillColor: Colors.white,
              enabledBorderColor: const Color(0xFF995C2D),
              disabledBorderColor: const Color(0xFFDA1414),
              focusedBorderColor: const Color(0xFF995C2D),
              textStyle: const TextStyle(
                fontSize: 24,
                color: Color(0xFF09101D),
                fontWeight: FontWeight.bold,
              ),
              borderRadius: BorderRadius.circular(12),
              onSubmit: controller.setOtp,
              fieldWidth: 60,
              borderWidth: 2,
              contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              showFieldAsBox: true,
            ),
            const SizedBox(height: 20),
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Resend code in ",
                    style: globalTextStyle(
                      color: const Color(0xFF09101D),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    formatTime(controller.startTime.value),
                    style: globalTextStyle(
                      color: const Color(0xFF995C2D),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 10),
            Obx(() {
              return controller.startTime.value == 0
                  ? TextButton(
                onPressed: controller.resend,
                child: const Text(
                  "Resend OTP",
                  style: TextStyle(
                    color: Color(0xFF995C2D),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
                  : const SizedBox.shrink();
            }),
            const Spacer(),
            CustomButtonContainer(
              text: "Verify",
              textColor: Colors.white,
              buttonColor: const Color(0xFF995C2D),
              onTap: () {
                Get.to(() => ChangePasswordView());
              },
            ),
          ],
        ),
      ),
    );
  }

  String formatTime(int time) {
    final minutes = time ~/ 60;
    final seconds = time % 60;
    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }
}
