import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:johnchen0213/core/const/app_colors.dart';
import '../controller/splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenController());
    return CupertinoPageScaffold(
      backgroundColor: AppColors.backgroundColor,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/splashImages/Fur_Seasons_Logo-removebg-preview 1.png",
              width: 216.78,
              height: 200,
            ),
            SizedBox(height: 100),
            SpinKitCircle(color: Colors.white, size: 80.0),
            //SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
