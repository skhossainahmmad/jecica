import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../../../share location/screen/share_location_screen.dart';

class PasswordChangeSuccess extends StatefulWidget {
  const PasswordChangeSuccess({super.key});

  @override
  State<PasswordChangeSuccess> createState() => _PasswordChangeSuccessState();
}

class _PasswordChangeSuccessState extends State<PasswordChangeSuccess> {
 /* @override
  void initState() {
    super.initState();
    // Auto-navigate after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Get.offAllNamed("/loginScreen"); // Or Get.toNamed("/loginScreen") if you want back navigation
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/splashImages/Fur_Seasons_Logo-removebg-preview 1.png",
                width: 216.78,
                height: 200,
              ),
              Text(
                "Congrats!",
                style: globalTextStyle(
                  color: Color(0xFF995C2D),
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Your account is ready to use",
                style: globalTextStyle(
                  color: Color(0xFF11104A),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 120,),
              CustomButtonContainer(
                buttonColor: const Color(0xFF995C2D),
                textColor: Colors.white,
                text: "Submit",
                onTap: () {
                  // Example validation
                  Get.to(ShareLocationScreen());
                  //Get.to(() => const PasswordChangeSuccess());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
