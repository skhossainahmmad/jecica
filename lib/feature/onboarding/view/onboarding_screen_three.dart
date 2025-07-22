/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/global_widegts/custom_button_2.dart';
import '../../../core/style/global_text_style.dart';
import '../../auth/login/view/login_screen.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: false,

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Image.asset("assets/images/ob3.png"),
            Spacer(),
            Align(
              alignment: Alignment.center,
              child: Text(
                "Never have another boring night again",
                style: globalTextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 67),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: Color(0xff35383F),
                  ),
                ),
                SizedBox(width: 8),
                 Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: Color(0xff35383F),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  width: 32, // bigger width
                  height: 8, // bigger height
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(8),
                    ), // rounded rectangle
                    color: Color(0xffFFFFFF),
                  ),
                ),
              ],
            ),

            Spacer(),
            CustomButton2(
              title: 'Get Started',
              onPress: () {
                Get.to(LoginScreen());
              },
            ),

            SizedBox(height: 26),
          ],
        ),
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/core/const/app_colors.dart';
import '../../../core/style/global_text_style.dart';
import '../../../core/global_widegts/bg_widget.dart';
import '../../welcome/welcome_screen.dart';
import '../widget/onboarding_custom_button.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      resizeToAvoidBottomInset: false,
      body: BgWidget(
        bgImagePath: "assets/splashImages/Onbarding-2.png",
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const Spacer(flex: 15), // Push content lower responsively
              Column(
                children: [
                  Text(
                    "Book Appointment with us",
                    style: globalTextStyle(
                      color: const Color(0xFF11104A),
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "tension free",
                    style: globalTextStyle(
                      color: const Color(0xFF11104A),
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 314,
                    child: Text(
                      "pet sitters who are caring for little companions for 24*7 hours",
                      style: globalTextStyle(
                        color: const Color(0xFF7C7E93),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              OnboardingCustomButton(
                onTap: (){
                  Get.to(WelcomeScreen());
                },
                imagePath: "assets/icons/double_arrow_FILL0_wght500_GRAD0_opsz48 1.png",
              ),
              /* CustomButton2(
                title: 'Next',
                onPress: () => Get.to(() => const OnboardingScreenThree()),
              ),*/
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Color(0xFF995C2D)
                    ),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Color(0xFFB79595),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Color(0xFF995C2D)
                    ),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Color(0xFFB79595),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    width: 40, // bigger width
                    height: 8, // bigger height
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(8),
                      ), // rounded rectangle
                      color: Color(0xFF995C2D),
                    ),
                  ),
                ],
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
