import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/core/const/app_colors.dart';

import '../../../core/global_widegts/custom_button_2.dart';
import '../../../core/style/global_text_style.dart';
import '../../../core/global_widegts/bg_widget.dart';
import '../widget/onboarding_custom_button.dart';
import 'onboarding_screen_two.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      resizeToAvoidBottomInset: false,
      body: BgWidget(
        bgImagePath: "assets/splashImages/onboarding1.png",
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const Spacer(flex: 15), // Push content lower responsively
              Column(
                children: [
                  Text(
                    "Find best Pet Care around",
                    style: globalTextStyle(
                      color: const Color(0xFF11104A),
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "your location",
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
                      "You can find easily near by you best barber and salon and enjoy best service experience",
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
                    Get.to(() => const OnboardingScreenTwo());
                  },
                imagePath: "assets/icons/double_arrow_FILL0_wght500_GRAD0_opsz48 1.png",
              ),
             /* CustomButton2(
                title: 'Next',
                onPress: () => Get.to(() => const OnboardingScreenTwo()),
              ),*/
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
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
