import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/core/nav_bar/navbar_screen/navbar_screen.dart';
import 'package:johnchen0213/core/nav_bar/navbar_screen/sitter_navbar.dart';

import '../../../../core/const/image_path.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../../../account text editing controller/account_text_editing_controller.dart';
import '../../forget_password/view/forget_password_screen.dart';
import '../../register/view/register_screen.dart';
import '../widget/user_widget.dart';
import '../widget/sitter_widget.dart'; // <-- import this

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AccountTextEditingController accountTextEditingController = Get.put(AccountTextEditingController());
  final RxString selectedRole = "User".obs;

  final List<String> roles = ["User", "Sitter"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            SizedBox(
              height: 200,
              width: 216.78,
              child: Image.asset("assets/splashImages/Fur_Seasons_Logo-removebg-preview 1.png"),
            ),
            Center(
              child: SizedBox(
                width: 291,
                child: Column(
                  children: [
                    Text(
                      "Hello User!",
                      style: globalTextStyle(
                        color: const Color(0xFF11104A),
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Welcome Back to the FUR SEASONS",
                      style: globalTextStyle(
                        color: const Color(0xFF7C7E93),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: roles.map((role) {
                final isSelected = selectedRole.value == role;
                return GestureDetector(
                  onTap: () => selectedRole.value = role,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    width: 160,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: isSelected ? const Color(0xFF995C2D) : const Color(0xFFF7F7F5),
                      border: Border.all(color: const Color(0xFF995C2D)),
                    ),
                    child: Text(
                      role,
                      style: TextStyle(
                        color: isSelected ? Colors.white : const Color(0xFFCACACA),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            )),
            const SizedBox(height: 20),
            Obx(() {
              return selectedRole.value == "User"
                  ?  UserWidget()
                  :  SitterWidget();
            }),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Switch(
                      value: accountTextEditingController.rememberMe.value, // Use an RxBool or bool variable
                      onChanged: (val) {
                        accountTextEditingController.rememberMe.value = val;
                      },
                    ),
                    Text("Remember me",style: globalTextStyle(
                      color: const Color(0xFF7C7E93),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                        textAlign: TextAlign.center),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    // Handle forget password action
                    Get.to(ForgetPasswordScreen()); // or whatever your route is
                  },
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20,),
            CustomButtonContainer(
  text: "Sign in",
  onTap: () {
    if (selectedRole.value == "User") {
      Get.offAll(() => BottomNavbar());  // Navigate to User bottom navbar
    } else if (selectedRole.value == "Sitter") {
      Get.offAll(() => SitterNavbar()); // Navigate to Sitter bottom navbar
    }
  },
  buttonColor: const Color(0xFF995C2D),
  textColor: Colors.white,
  borderColor: Colors.transparent,
),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account?"),
                GestureDetector(
                  onTap: () {
                    Get.to(RegisterScreen());
                  },
                  child: Text(
                    " Register Now",
                    style: TextStyle(
                      color: const Color(0xFF995C2D),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}
