import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/global_widegts/bg_widget.dart';
import '../../../../core/style/global_text_style.dart';
import '../auth/login/view/login_screen.dart';
import '../auth/register/view/register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: BgWidget(
        bgImagePath: "assets/images/WelcomeScreen.png",
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 6),
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Text(
                      "Find a New Pet for you",
                      style: globalTextStyle(
                        color: const Color(0xFF11104A),
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Join and discover your favorite pet in your locality",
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
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildButton(
                    label: 'Sign in',
                    onTap: () {
                      Get.to( LoginScreen());
                    },
                    backgroundColor: const Color(0xFFF7F7F5),
                    textColor: const Color(0xFF8F9093),
                  ),
                  const SizedBox(width: 20),
                  _buildButton(
                    label: 'Sign up',
                    onTap: () {
                      Get.to(RegisterScreen());
                      // Navigate to sign up screen
                    },
                    backgroundColor: const Color(0xFF995C2D),
                    textColor: Colors.white,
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

  Widget _buildButton({
    required String label,
    required VoidCallback onTap,
    required Color backgroundColor,
    required Color textColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 135,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: backgroundColor,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
