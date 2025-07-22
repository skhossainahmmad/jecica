import 'package:flutter/material.dart';

class OnboardingCustomButton extends StatelessWidget {
  const OnboardingCustomButton({
    super.key,
    required this.onTap,
    required this.imagePath,
  });

  final VoidCallback onTap;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 64,
        width: 64,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: const Color(0xFF995C2D),
        ),
        child: Center(
          child: Image.asset(
            imagePath,
            height: 17,
            width: 17,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
