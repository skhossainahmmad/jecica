import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/global_widegts/custom_button_container.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/sign_up_controller.dart';

class TermsAndConditionView extends StatelessWidget {
  TermsAndConditionView({super.key});
  final SignUpController controller = Get.put(SignUpController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.only(
          left: 24,
          right: 24,
          top: 60,
          bottom: 50,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Terms and condition",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Read all terms and condition carefully",
                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Terms and Conditions Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   "Terms and condition",
                    //   style: globalTextStyle(
                    //     color: Colors.white,
                    //     fontSize: 16,
                    //     fontWeight: FontWeight.w700,
                    //   ),
                    // ),
                    const SizedBox(height: 10),
                    Text(
                      // "Last updated: January 2025\n\n"
                      // "Welcome to [App Name]! By using our app or website, you agree to the following terms and conditions.\n\n"
                      // "1. Eligibility: You must be at least 18 years old to use our services.\n"
                      // "2. Account Creation: To use the app, you must create an account and provide accurate information. You are responsible for your account and activities.\n"
                      // "3. Acceptable Use: You agree to use the platform responsibly. Don't engage in harassment, post illegal content, or impersonate others.\n"
                      // "4. Privacy: We collect personal data as described in our [Privacy Policy]. By using our services, you consent to this data collection.\n"
                      // "5. In-App Purchases: Our app may offer paid features. By purchasing, you agree to the terms and payment fees.\n"
                      // "6. Content: You own the content you share, but you grant us a license to use it within the app. We may remove inappropriate content.\n"
                      // "7. Termination: We can suspend or terminate your account for violations of these terms. You may also delete your account at any time.\n"
                      // "8. Limitation of Liability: We're not liable for any losses or damages from using the app. Use it at your own risk.\n"
                      // "9. Changes: We may update these terms at any time. Continued use of the app means you accept the changes.",
                      """
Welcome to FirstDate! These Terms and Conditions ("Terms") govern your access and use of FirstDate (the "App"), including all features, services, and content provided through the platform. By using the App, you agree to these Terms. If you do not agree, please do not use the App.

1. Eligibility
• You must be at least 18 years old to use the App.
• By using the App, you confirm that you have the legal capacity to enter into this agreement.
• You must not be prohibited from using online dating services under any applicable law.

2. Account Registration
• To use FirstDate, you must create an account with accurate and up-to-date information.
• You are responsible for maintaining the security of your login credentials.
• You must not share your account or create multiple accounts.
• FirstDate reserves the right to suspend or terminate accounts that violate these Terms.

3. User Conduct
By using FirstDate, you agree NOT to:
• Use the App for any illegal, fraudulent, or harmful activity.
• Impersonate another person or provide false information.
• Harass, threaten, or harm other users.
• Send spam, solicitations, or advertisements without permission.
• Post or share explicit, offensive, or illegal content.
• Attempt to hack, disrupt, or compromise the security of the App.

4. Content Ownership & Rights
• You retain ownership of any content (e.g., photos, messages, profile details) you post on FirstDate.
• By posting content, you grant FirstDate a non-exclusive, worldwide, royalty-free license to use, display, and distribute your content within the App for service-related purposes.
• You must not use, copy, or distribute other users’ content without their permission.

5. Privacy & Data Protection
• FirstDate values your privacy. Your personal information will be collected, stored, and used in accordance with our Privacy Policy.
• You are responsible for managing your privacy settings within the App.
• FirstDate does not guarantee the confidentiality of messages or interactions between users.

6. Safety & Disclaimers
• FirstDate does not conduct background checks on users and does not guarantee the accuracy of profiles.
• Users are responsible for verifying information and taking safety precautions when interacting with others.
• FirstDate is not responsible for any harm, damages, or issues arising from user interactions, whether online or offline.

7. Subscription & Payments (If Applicable)
• Some features of FirstDate may require a paid subscription.
• Payments are processed through third-party providers and are subject to their terms.
• All payments are non-refundable unless stated otherwise.
• FirstDate reserves the right to change pricing and subscription terms with prior notice.

8. Termination of Use
• You may delete your account at any time.
• FirstDate may terminate or suspend your account if you violate these Terms.
• Any violation of these Terms may result in legal action.

9. Limitation of Liability
• FirstDate is provided on an “as is” basis without warranties of any kind.
• FirstDate is not liable for any loss, injury, damages, or disputes arising from the use of the App.
• FirstDate is not responsible for the actions of users on or off the platform.

10. Changes to Terms
• FirstDate may update these Terms at any time.
• Users will be notified of significant changes.
• Continued use of the App after changes means you accept the new Terms.

By using FirstDate, you acknowledge that you have read, understood, and agreed to these Terms and Conditions.

Happy Dating! ❤️
""",

                      style: globalTextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Button
            CustomButtonContainer(
              text: "Agree all terms & condition",
              onTap: () {
                // Add your logic here
                controller.updateUserData();
                //Get.offAll(() => BottomNavbar());
              },
            ),
          ],
        ),
      ),
    );
  }
}
