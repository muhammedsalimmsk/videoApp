import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'views/onboarding/onboarding_page1.dart';
import 'views/onboarding/onboarding_page2.dart';
import 'views/home/home_page.dart';
import 'views/subjects/subjects_page.dart';
import 'views/streak/streak_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = GetStorage();
    final isOnboardingCompleted = storage.read(AppConstants.onboardingKey) ?? false;
    
    return GetMaterialApp(
      title: 'Learning App',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: isOnboardingCompleted ? AppRoutes.home : AppRoutes.onboarding1,
      getPages: [
        GetPage(
          name: AppRoutes.onboarding1,
          page: () => OnboardingPage1(),
        ),
        GetPage(
          name: AppRoutes.onboarding2,
          page: () => OnboardingPage2(),
        ),
        GetPage(
          name: AppRoutes.home,
          page: () => HomePage(),
        ),
        GetPage(
          name: AppRoutes.subjects,
          page: () => SubjectsPage(),
        ),
        GetPage(
          name: AppRoutes.streak,
          page: () => StreakPage(),
        ),
      ],
    );
  }
}
