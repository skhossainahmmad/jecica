import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../../../account text editing controller/account_text_editing_controller.dart';
import '../../login/view/login_screen.dart';
import '../widget/register_sitter_widget.dart';
import '../widget/register_user_widget.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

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
                      "Create your Account",
                      style: globalTextStyle(
                        color: const Color(0xFF11104A),
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Create Your Account for Better Experience",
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
                  ?  RegisterUserWidget()
                  :  RegisterSitterWidget();
            }),
            const SizedBox(height: 20),
            CustomButtonContainer(
              text: "Sign Up",
              onTap: () {
                // Your signup logic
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
                    Get.to(LoginScreen());
                  },
                  child: Text(
                    " Sign in",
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
