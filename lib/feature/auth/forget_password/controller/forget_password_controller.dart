import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../../core/network_caller/endpoints.dart';
import '../../email_verification_code/view/email_verification_view.dart';
class ForgetPasswordController extends GetxController {
  TextEditingController emailController = TextEditingController();

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> sendEmail() async {
    String email = emailController.text.trim();

    if (email.isEmpty) {
      EasyLoading.showError("Please enter your email");
      return;
    }

    // Validate email format
    RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
    );
    if (!emailRegex.hasMatch(email)) {
      EasyLoading.showError("Invalid email format");
      return;
    }

    try {
      EasyLoading.show(status: 'Sending OTP...');

      // API request
      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/auth/resend-otp"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['success'] == true) {
          EasyLoading.showSuccess(data['message']);
          // Navigate to OTP screen

          Get.to(() => EmailVerificationView(), arguments: {"email": email});
        } else {
          EasyLoading.showError(data['message'] ?? "Something went wrong");
        }
      } else {
        EasyLoading.showError(
          "Failed to send OTP: ${response.statusCode}. Please try again.",
        );
      }
    } catch (e) {
      EasyLoading.showError("An error occurred. Please try again.");
      if (kDebugMode) {
        print("Error: $e");
      }
    } finally {
      EasyLoading.dismiss();
    }
  }
}
