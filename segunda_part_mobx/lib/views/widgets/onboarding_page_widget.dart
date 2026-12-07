import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class OnboardingPageWidget extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool isDeliveryDriver;

  const OnboardingPageWidget({
    Key? key,
    required this.title,
    required this.imagePath,
    this.isDeliveryDriver = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textBlack,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 50),
        Flexible(
          child: isDeliveryDriver
              ? Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.red, width: 1.0),
                  ),
                  child: ClipOval(
                    child: Image.asset(imagePath, fit: BoxFit.cover),
                  ),
                )
              : Image.asset(imagePath, fit: BoxFit.contain),
        ),
      ],
    );
  }
}
