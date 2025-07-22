import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import '../../../../core/const/app_texts.dart';
import '../../../../core/network_caller/endpoints.dart';
import '../../../../core/services_class/local_service/shared_preferences_helper.dart';
import '../../../bottom_nav_bar/view/bottom_navbar.dart';

class LoginController extends GetxController {
  RxBool isPasswordVisible = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController forgetpasswordEmailController = TextEditingController();
  final GlobalKey<FormState> logInGlobalKey = GlobalKey<FormState>();

  // NotificationServices notificationServices = NotificationServices();

  String? fcmToken;
  var isClicked = false.obs;

  @override
  void onInit() {
    super.onInit();
    // notificationServices.requestNotificationPermission();
    // notificationServices.firebaseInit();
    // notificationServices.getDeviceToken().then((value) {
    //   if (kDebugMode) {
    //     print("////////The device token is $value");
    //   }
    //   fcmToken = value;
    // });
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    forgetpasswordEmailController.dispose();
    super.onClose();
  }

  void togglePasswordVisible() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login(BuildContext context) async {
    if (isClicked.value) return; // Prevent multiple taps
    isClicked.value = true;

    String email = emailController.text.trim();
    String password = passwordController.text;

    RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
    );

    if (email.isEmpty) {
      EasyLoading.showError(AppTexts.emailhint);
      isClicked.value = false;
      return;
    } else if (!emailRegex.hasMatch(email)) {
      EasyLoading.showError("Invalid email format");
      isClicked.value = false;
      return;
    } else if (password.isEmpty) {
      EasyLoading.showError(AppTexts.passwordhint);
      isClicked.value = false;
      return;
    } else if (password.length < 6) {
      EasyLoading.showError("Password must be at least 6 characters");
      isClicked.value = false;
      return;
    }

    try {
      EasyLoading.show(status: 'Logging in...');
      Map<String, String> requestBody = {
        'email': email,
        'password': password,
        //"fcmToken": fcmToken ?? "",
      };
      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (kDebugMode) {
          print("Unexpected error: ${response.body}");
        }
        var token = data['data']['token']; // Adjust for nested structure
        if (kDebugMode) {
          print("Unexpected error: $token");
        }

        // Save token in SharedPreferences
        await SharedPreferencesHelper.saveAccessToken(token);
        //await SharedPreferencesHelper.saveFcmToken(fcmToken!);

        // Navigate to the next screen
        Get.offAll(() => BottomNavbar()); // Replace with your home screen
      } else if (response.statusCode == 404) {
        EasyLoading.showError("Invalid email or password");
      } else {
        EasyLoading.showError("Unexpected error: ${response.statusCode}");
        if (kDebugMode) {
          print("Unexpected error: ${response.statusCode}");
        }
      }
    } catch (e) {
      EasyLoading.showError(
        'Unable to connect to the server. Please try again.',
      );
      if (kDebugMode) {
        print("Error: $e");
      }
    } finally {
      EasyLoading.dismiss();
      isClicked.value = false;
    }
  }
}
