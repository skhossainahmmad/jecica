import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/account%20text%20editing%20controller/account_text_editing_controller.dart';
import 'package:johnchen0213/feature/auth/change_password/view/password_change_success.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/global_widegts/custom_text_field.dart';
import '../../../../core/style/global_text_style.dart';
import '../../../User flow/profile/screen/user_profile_create_screen.dart';
import '../controller/change_password_controller.dart';

class ChangePasswordView extends StatelessWidget {
  ChangePasswordView({super.key});

  //final ChangePasswordController controller = Get.put(ChangePasswordController());
  final AccountTextEditingController accountTextEditingController = Get.put(AccountTextEditingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 60, bottom: 50),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => Get.back(),
                  child: const Icon(Icons.arrow_back, color: Color(0xFF11104A), size: 16),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Change password",
                        style: globalTextStyle(
                          color: const Color(0xFF11104A),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Your new password must be different from your previous password",
                        softWrap: true,
                        style: globalTextStyle(
                          color: const Color(0xFF7C7E93),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),

            // Password Field
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Password",
                style: globalTextStyle(
                  color: const Color(0xFF11104A),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Obx(
                  () => CustomTextField(
                controller: accountTextEditingController.conformPassword,
                hintText: "e.g. #123@156",
                isObscure: !accountTextEditingController.isPasswordVisible.value,
                suffixIcon: IconButton(
                  icon: Icon(
                    accountTextEditingController.isPasswordVisible.value ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white,
                    size: 24,
                  ),
                  onPressed: () => accountTextEditingController.isPasswordVisible.toggle(),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Confirm Password Field
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Confirm Password",
                style: globalTextStyle(
                  color: const Color(0xFF11104A),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Obx(
                  () => CustomTextField(
                controller: accountTextEditingController.conformPassword,
                hintText: "e.g. #123@156",
                isObscure: !accountTextEditingController.isConfirmPasswordVisible.value,
                suffixIcon: IconButton(
                  icon: Icon(
                    accountTextEditingController.isConfirmPasswordVisible.value ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white,
                    size: 24,
                  ),
                  onPressed: () => accountTextEditingController.isConfirmPasswordVisible.toggle(),
                ),
              ),
            ),
            const Spacer(),

            // Submit Button
            CustomButtonContainer(
              buttonColor: const Color(0xFF995C2D),
              textColor: Colors.white,
              text: "Submit",
              onTap: () {
                // Example validation
                if (accountTextEditingController.password.text != accountTextEditingController.conformPassword.text) {
                  Get.snackbar("Error", "Passwords do not match",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white);
                  return;
                }
                // You can also validate length or symbols here

                Get.to(CreatePetProfileScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
