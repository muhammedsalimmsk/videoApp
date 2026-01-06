import 'package:get/get.dart';
import '../../core/services/api_service.dart';
import '../../models/streak_model.dart';

class StreakController extends GetxController {
  final ApiService _apiService = ApiService();
  
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  
  final streakData = Rxn<StreakModel>();
  final currentDayData = Rxn<StreakDay>();

  @override
  void onInit() {
    super.onInit();
    loadStreaks();
  }

  Future<void> loadStreaks() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // API call
      final response = await _apiService.get('streak.php');
      
      print('=== Streak API Response ===');
      print(response.toString());
      print('===========================');

      streakData.value = StreakModel.fromJson(response);
      
      // Find current day
      if (streakData.value != null) {
        currentDayData.value = streakData.value!.days.firstWhere(
          (day) => day.isCurrent,
          orElse: () => streakData.value!.days.first,
        );
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = e.toString();
      print('=== Streak API Error ===');
      print(e.toString());
      print('========================');
    }
  }

  StreakDay? getDayByNumber(int dayNumber) {
    if (streakData.value == null) return null;
    try {
      return streakData.value!.days.firstWhere(
        (day) => day.dayNumber == dayNumber,
      );
    } catch (e) {
      return null;
    }
  }
}
