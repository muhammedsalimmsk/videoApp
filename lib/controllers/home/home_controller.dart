import 'package:get/get.dart';
import '../../core/services/api_service.dart';
import '../../models/course_model.dart';
import '../../models/live_session_model.dart';
import '../../models/community_model.dart';
import '../../models/testimonial_model.dart';
import '../../models/home_api_response.dart';

class HomeController extends GetxController {
  final ApiService _apiService = ApiService();

  final isLoading = true.obs;
  final errorMessage = ''.obs;

  final activeCourse = Rxn<CourseModel>();
  final popularCourses = <CourseModel>[].obs;
  final categories = <String>[].obs;
  final selectedCategory = 'KTET'.obs;
  final liveSession = Rxn<LiveSessionModel>();
  final community = Rxn<CommunityModel>();
  final testimonials = <TestimonialModel>[].obs;
  final currentStreak = 7.obs;
  final userName = 'Arjun'.obs;

  // Banner slider
  final banners = <Map<String, String>>[].obs;
  final currentBannerIndex = 0.obs;

  // Store all popular course categories from API
  final _allPopularCourseCategories = <PopularCourseCategory>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Fetch data from API
      final response = await _apiService.get('home.php');
      final homeData = HomeApiResponse.fromJson(response);

      print(
        'API Response - Hero Banners Count: ${homeData.heroBanners.length}',
      );
      for (var banner in homeData.heroBanners) {
        print(
          'Banner: ${banner.title}, Image: ${banner.image}, Active: ${banner.isActive}',
        );
      }

      // Map user data
      userName.value = homeData.user.name;
      currentStreak.value = homeData.user.streak.days;

      // Load all sections
      loadBannersFromApi(homeData.heroBanners);
      loadActiveCourseFromApi(homeData.activeCourse);
      loadPopularCoursesFromApi(homeData.popularCourses);
      loadLiveSessionFromApi(homeData.liveSession);
      loadCommunityFromApi(homeData.community);
      loadTestimonialsFromApi(homeData.testimonials);

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = e.toString();
      print('Error loading home data: $e');
    }
  }

  void loadActiveCourseFromApi(ActiveCourseData? courseData) {
    if (courseData != null) {
      activeCourse.value = CourseModel(
        id: courseData.id.toString(),
        title: courseData.title,
        description: courseData.title,
        imageUrl: '',
        category: courseData.title.split(' - ').isNotEmpty
            ? courseData.title.split(' - ')[0]
            : '',
        progress: courseData.progress,
        totalTests: courseData.totalTests,
        completedTests: courseData.testsCompleted,
      );
    }
  }

  void loadPopularCoursesFromApi(List<PopularCourseCategory> categoriesData) {
    // Store all categories data
    _allPopularCourseCategories.value = categoriesData;

    // Extract category names
    categories.value = categoriesData.map((cat) => cat.name).toList();

    // If no category selected yet, select the first one
    if (categories.isNotEmpty && !categories.contains(selectedCategory.value)) {
      selectedCategory.value = categories.first;
    }

    // Load courses for selected category
    _updatePopularCoursesForCategory();
  }

  void _updatePopularCoursesForCategory() {
    final matchingCategories = _allPopularCourseCategories
        .where((cat) => cat.name == selectedCategory.value)
        .toList();

    if (matchingCategories.isNotEmpty) {
      final selectedCat = matchingCategories.first;
      popularCourses.value = selectedCat.courses.map((course) {
        return CourseModel(
          id: course.id.toString(),
          title: course.title,
          description: course.title,
          imageUrl: course.image,
          category: selectedCat.name,
        );
      }).toList();
    } else {
      popularCourses.value = [];
    }
  }

  void loadLiveSessionFromApi(LiveSessionData? sessionData) {
    if (sessionData != null) {
      liveSession.value = LiveSessionModel(
        id: sessionData.id.toString(),
        title: sessionData.title,
        instructor: sessionData.instructor.name,
        sessionInfo: 'Session ${sessionData.sessionDetails.sessionNumber}',
        date:
            '${sessionData.sessionDetails.date} ${sessionData.sessionDetails.time}',
        isLive: sessionData.isLive,
      );
    }
  }

  void loadCommunityFromApi(CommunityData? communityData) {
    if (communityData != null) {
      community.value = CommunityModel(
        id: communityData.id.toString(),
        name: communityData.name,
        activeMembers: communityData.activeMembers,
        description: communityData.description,
        recentPosts: communityData.recentActivity.recentPosts,
      );
    }
  }

  void loadTestimonialsFromApi(List<TestimonialData> testimonialsData) {
    testimonials.value = testimonialsData.map((testimonial) {
      return TestimonialModel(
        id: testimonial.id.toString(),
        name: testimonial.learner.name,
        comment: testimonial.review,
        rating: 5.0, // Default rating since API doesn't provide it
        avatarUrl: testimonial.learner.avatar,
      );
    }).toList();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    _updatePopularCoursesForCategory();
  }

  void loadBannersFromApi(List<BannerData> bannersData) {
    print('loadBannersFromApi called with ${bannersData.length} banners');

    // Show all banners (not just active ones) so users can see all available banners
    final bannerList = <Map<String, String>>[];
    for (var banner in bannersData) {
      print(
        'Processing banner - Title: ${banner.title}, Image: ${banner.image}, IsActive: ${banner.isActive}',
      );
      bannerList.add({
        'title': banner.title,
        'image': banner.image.trim(), // Trim any whitespace
      });
    }

    banners.value = bannerList;

    print('Loaded ${banners.length} banners into controller');
    for (var i = 0; i < banners.length; i++) {
      print(
        'Banner $i in controller: title=${banners[i]['title']}, image=${banners[i]['image']}',
      );
    }

    // Reset banner index if needed
    if (currentBannerIndex.value >= banners.length) {
      currentBannerIndex.value = 0;
    }
  }

  void updateBannerIndex(int index) {
    if (index >= 0 && index < banners.length) {
      currentBannerIndex.value = index;
    }
  }
}
