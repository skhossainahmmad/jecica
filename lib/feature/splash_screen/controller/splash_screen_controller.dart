import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/services_class/local_service/shared_preferences_helper.dart';
import '../../../route/route.dart';
import '../../Sitter flow/bottom_nav_bar/view/bottom_navbar.dart';
import '../../onboarding/view/onboarding_screen_one.dart';

class SplashScreenController extends GetxController {
  void checkIsLogin() {
    Timer(const Duration(seconds: 3), () async {
      String? token = await SharedPreferencesHelper.getAccessToken();
      bool isFirstLaunch = await SharedPreferencesHelper.isFirstLaunch();

      if (kDebugMode) {
        print("Access Token: $token");
        print("Is First Launch: $isFirstLaunch");
      }

      if (isFirstLaunch) {
        // Show onboarding screen and mark it as completed
        await SharedPreferencesHelper.setFirstLaunch();
        Get.offAll(OnboardingScreenOne());
      } else {
        if (token == null || token.isEmpty) {
          Get.offAll(OnboardingScreenOne());
          //Get.offAllNamed(AppRoute.loginScreen);
        } else {
          Get.offAll(BottomNavbar());
        }
      }
    });
  }

  @override
  void onInit() {
    super.onInit();
    checkIsLogin();
  }
}
