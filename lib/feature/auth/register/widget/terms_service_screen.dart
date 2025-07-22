import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row with Back Button
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child:
                          Icon(Icons.arrow_back, color: Colors.white, size: 20),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Terms and Conditions",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    _termsAndConditionsText, // Separate String for Readability
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Extracted Terms & Conditions Text (for better readability)
const String _termsAndConditionsText = """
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
""";
