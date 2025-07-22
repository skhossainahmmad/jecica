import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/signup_verification_controller.dart';

class SignupVerificationView extends StatelessWidget {
  SignupVerificationView({super.key});

  final SignupVerificationController controller = Get.put(
    SignupVerificationController(),
  );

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
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size:
                        MediaQuery.of(context).size.width *
                        0.04, // Responsive size
                  ),
                ),
                SizedBox(
                  width:
                      MediaQuery.of(context).size.width *
                      0.03, // Responsive spacing
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Verification code",
                        style: globalTextStyle(
                          color: Colors.white,
                          fontSize:
                              MediaQuery.of(context).size.width *
                              0.045, // Responsive font size
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ), // Add spacing between the text blocks
                      Text(
                        "We have sent the verification code to your email",
                        softWrap: true,
                        style: globalTextStyle(
                          color: const Color(0xffCCCCCC),
                          fontSize:
                              MediaQuery.of(context).size.width *
                              0.035, // Responsive font size
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 50),
            OtpTextField(
              numberOfFields: 4,
              borderColor: Color(0xFFE5E7EB),
              fillColor: Color(0xFF252525),
              textStyle: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              borderRadius: BorderRadius.circular(12),
              onSubmit: (otp) {
                controller.setOtp(otp);
                if (kDebugMode) {
                  print("Entered OTP: $otp");
                }
              },
              fieldWidth: 60,
              borderWidth: 2,
              contentPadding: EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 15,
              ),
              showFieldAsBox: true,
            ),
            SizedBox(height: 20),
            // Timer
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Resend code in ",
                    style: globalTextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    formatTime(controller.startTime.value),
                    style: globalTextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              );
            }),
            SizedBox(height: 20),
            Obx(() {
              return controller.startTime.value == 0
                  ? InkWell(
                    onTap: controller.resend,
                    child: Text(
                      "Resend",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                  : SizedBox.shrink();
            }),
            const Spacer(),
            CustomButtonContainer(
              text: "Verify",
              onTap: () {
                controller.verifyOtp();
                //Get.to(YourNameScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  String formatTime(int time) {
    int minutes = time ~/ 60;
    int seconds = time % 60;
    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }
}
