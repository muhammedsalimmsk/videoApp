import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../core/constants/app_constants.dart';
import '../../core/routes/app_routes.dart';

class OnboardingController extends GetxController {
  final _storage = GetStorage();
  final currentPage = 0.obs;

  @override
  void onInit() {
    super.onInit();
    currentPage.value = 0;
  }

  void nextPage() {
    if (currentPage.value == 0) {
      currentPage.value = 1;
      Get.toNamed(AppRoutes.onboarding2);
    } else {
      completeOnboarding();
      Get.offAllNamed(AppRoutes.home);
    }
  }

  void skipOnboarding() {
    completeOnboarding();
    Get.offAllNamed(AppRoutes.home);
  }

  void completeOnboarding() {
    _storage.write(AppConstants.onboardingKey, true);
  }

  bool isOnboardingCompleted() {
    return _storage.read(AppConstants.onboardingKey) ?? false;
  }
}

