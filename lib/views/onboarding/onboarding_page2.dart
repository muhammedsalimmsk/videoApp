import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/onboarding/onboarding_controller.dart';
import '../../core/theme/app_theme.dart';

class OnboardingPage2 extends StatelessWidget {
  OnboardingPage2({super.key});

  final OnboardingController controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            // Image Section
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppTheme.primaryColor,
                ),
                child: Image.asset(
                  'assets/onboardtwo.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Content Section
            Expanded(
              flex: 5,
              child: ClipPath(
                clipper: OvalTopClipper(),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppTheme.white,
                  ),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        const SizedBox(height: 30),
                        // Icon
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(
                            'assets/roundart.png',
                            width: 30,
                            height: 30,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Title
                        const Text(
                          'Learn. Practice. Succeed.',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        // Description
                        Text(
                          'Structured content, mock tests, and progress tracking in one place.',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppTheme.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                        // Pagination Dots
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: AppTheme.lightGrey,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        // Next Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => controller.nextPage(),
                            child: const Text('Next'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Skip Button
                        TextButton(
                          onPressed: () => controller.skipOnboarding(),
                          child: const Text('Skip'),
                        ),
                        const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OvalTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    
    // Create oval curve at the top
    // Using elliptical radius for a more pronounced curve
    final curveHeight = size.height * 0.15; // Height of the curve - increased for more pronounced oval
    
    // Start from top-left with oval curve
    path.moveTo(0, curveHeight);
    path.quadraticBezierTo(
      size.width * 0.25, 0,
      size.width * 0.5, 0,
    );
    path.quadraticBezierTo(
      size.width * 0.75, 0,
      size.width, curveHeight,
    );
    
    // Continue to bottom-right
    path.lineTo(size.width, size.height);
    
    // Continue to bottom-left
    path.lineTo(0, size.height);
    
    // Close the path back to start
    path.close();
    
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
