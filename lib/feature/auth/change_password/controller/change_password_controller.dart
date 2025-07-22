import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/network_caller/endpoints.dart';
import '../view/password_change_success.dart';

class ChangePasswordController extends GetxController {
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;

  String email = ''; // Email passed as argument

  @override
  void onInit() {
    super.onInit();
    email = Get.arguments?['email']; // Fetch email from arguments
  }

  Future<void> resetPassword() async {
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    // Input validation
    if (password.isEmpty || confirmPassword.isEmpty) {
      EasyLoading.showError("Both password fields are required");
      return;
    }
    if (password != confirmPassword) {
      EasyLoading.showError("Passwords do not match");
      return;
    }
    if (password.length < 8) {
      EasyLoading.showError("Password must be at least 8 characters");
      return;
    }

    try {
      EasyLoading.show(status: 'Resetting password...');
      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/auth/reset-password"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['success'] == true) {
          EasyLoading.showSuccess("Password reset successfully");
          Get.off(() => PasswordChangeSuccess());
        } else {
          EasyLoading.showError(data['message'] ?? "Password reset failed");
        }
      } else {
        EasyLoading.showError("Error: ${response.statusCode}");
      }
    } catch (e) {
      EasyLoading.showError("An error occurred. Please try again.");
    } finally {
      EasyLoading.dismiss();
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
