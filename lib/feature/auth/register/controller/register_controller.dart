import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/network_caller/endpoints.dart';
import '../../../../core/services_class/local_service/shared_preferences_helper.dart';
import '../../signup_verification_code/view/signup_verification_view.dart';

class RegisterController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var isPasswordVisible = false.obs;

  Future<void> registerUser() async {
    String email = emailController.text.trim();
    String phoneNumber = phoneController.text.trim();
    String password = passwordController.text.trim();

    // Validate inputs
    if (email.isEmpty || phoneNumber.isEmpty || password.isEmpty) {
      EasyLoading.showError("All fields are required");
      return;
    }
    if (!RegExp(
      r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
    ).hasMatch(email)) {
      EasyLoading.showError("Invalid email format");
      return;
    }
    if (phoneNumber.length < 10) {
      EasyLoading.showError("Phone number must be at least 10 digits");
      return;
    }
    if (password.length < 8) {
      EasyLoading.showError("Password must be at least 8 characters");
      return;
    }

    try {
      EasyLoading.show(status: 'Registering...');

      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/users/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "phoneNumber": phoneNumber,
          "password": password,
        }),
      );

      if (kDebugMode) {
        print("Register API Response: ${response.body}");
      }

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['success'] == true) {
          EasyLoading.showSuccess(data['message']);
          String userId = data['data']['id'];
          String userEmail = data['data']['email'];

          // Store the userId and email in SharedPreferences
          await SharedPreferencesHelper.saveUserId(userId);
          await SharedPreferencesHelper.saveUserEmail(userEmail);

          if (kDebugMode) {
            print("User ID: $userId");
            print("User Email: $userEmail");
          }

          // Navigate to the OTP verification screen
          Get.offAll(
            () => SignupVerificationView(),
            arguments: {"email": userEmail},
          );
        } else {
          String errorMessage = data['message'] ?? "Registration failed";
          if (errorMessage.contains("User with this email")) {
            EasyLoading.showError("The email already exists");
          } else {
            EasyLoading.showError(errorMessage);
          }
        }
      } else {
        EasyLoading.showError("This email already exists");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Exception in registerUser: $e");
      }
      EasyLoading.showError("An error occurred. Please try again.");
    } finally {
      EasyLoading.dismiss();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
