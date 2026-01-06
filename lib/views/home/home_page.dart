import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home/home_controller.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../models/course_model.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.primaryColor),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${controller.errorMessage.value}'),
                ElevatedButton(
                  onPressed: () => controller.loadHomeData(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return Stack(
          children: [
            // Half Oval Background Container
            _buildHalfOvalContainer(),
            // Scrollable Content
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting Section
                  _buildGreetingSection(),
                  const SizedBox(height: 20),
                  // Banner Section
                  _buildBannerSection(),
                  const SizedBox(height: 30),
                  // Active Course Section
                  if (controller.activeCourse.value != null)
                    _buildActiveCourseSection(),
                  const SizedBox(height: 20),
                  // Popular Courses Section
                  _buildPopularCoursesSection(),
                  const SizedBox(height: 20),
                  // Live Session Section
                  if (controller.liveSession.value != null)
                    _buildLiveSessionSection(),
                  const SizedBox(height: 20),
                  // Community Section
                  if (controller.community.value != null)
                    _buildCommunitySection(),
                  const SizedBox(height: 20),
                  // Testimonials Section
                  _buildTestimonialsSection(),
                  const SizedBox(height: 20),
                  // Contact Section
                  _buildContactSection(),
                  const SizedBox(height: 100), // Space for bottom nav
                ],
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHalfOvalContainer() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ClipPath(
        clipper: HalfHorizontalOvalClipper(),
        child: Container(
          height: 200,
          decoration: const BoxDecoration(color: AppTheme.primaryColor),
          child: Stack(
            children: [
              // Clipart overlay
              Positioned.fill(
                child: Image.asset(
                  'assets/Clip path group.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.centerRight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGreetingSection() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(
              () => Text(
                'Good Morning, ${controller.userName.value}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.white,
                ),
              ),
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.streak),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Obx(
                      () => Row(
                        children: [
                          const Text(
                            'Day ',
                            style: TextStyle(
                              color: AppTheme.primaryColor,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            '${controller.currentStreak.value}',
                            style: const TextStyle(
                              color: AppTheme.primaryColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(' 🔥', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.notifications, color: AppTheme.white),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerSection() {
    return Obx(() {
      // Use banners if available, otherwise show default banner
      final bannersList = controller.banners.isNotEmpty
          ? controller.banners
          : [
              {
                'title': 'Master New Skills\nAnytime, Anywhere',
                'image': 'assets/banner.jpg',
              },
            ];

      // Debug output
      print('Banner Section - Total banners: ${bannersList.length}');
      for (var i = 0; i < bannersList.length; i++) {
        print(
          'Banner $i: ${bannersList[i]['title']}, Image: ${bannersList[i]['image']}',
        );
      }

      return Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: 180,
            child: PageView.builder(
              onPageChanged: (index) => controller.updateBannerIndex(index),
              itemCount: bannersList.length,
              itemBuilder: (context, index) {
                final banner = bannersList[index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFf38BAC6), // Left side
                          Color(0xFFf2F49C8), // Right side
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Image on the right with concave curved left edge
                        Positioned(
                          right: 0,
                          top: 0,
                          bottom: 0,
                          width: 180,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topRight: const Radius.circular(16),
                                bottomRight: const Radius.circular(16),
                                // Create concave curve on left side using elliptical radii
                                // Smaller X value = more pronounced inward curve
                                topLeft: const Radius.elliptical(60, 250),
                                bottomLeft: const Radius.elliptical(60, 250),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(
                                topRight: const Radius.circular(16),
                                bottomRight: const Radius.circular(16),
                                topLeft: const Radius.elliptical(60, 200),
                                bottomLeft: const Radius.elliptical(60, 200),
                              ),
                              child: _buildBannerImageWidget(banner['image']),
                            ),
                          ),
                        ),
                        // Text on the left, vertically centered
                        Positioned(
                          left: 20,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: Text(
                              banner['title'] ??
                                  'Master New Skills\nAnytime, Anywhere',
                              style: const TextStyle(
                                color: AppTheme.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Pagination dots at the bottom
          const SizedBox(height: 8),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                bannersList.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: controller.currentBannerIndex.value == index
                        ? Colors.yellow
                        : AppTheme.white.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildBannerImageWidget(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return Image.asset(
        'assets/banner.jpg',
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        alignment: Alignment.centerRight,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(color: AppTheme.white.withOpacity(0.1)),
            child: const Icon(Icons.image, size: 60, color: AppTheme.white),
          );
        },
      );
    }

    // Check if it's a network URL (http or https)
    final isNetworkImage =
        imageUrl.toLowerCase().startsWith('http://') ||
        imageUrl.toLowerCase().startsWith('https://');

    if (isNetworkImage) {
      return Image.network(
        imageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        alignment: Alignment.centerRight,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(color: AppTheme.white.withOpacity(0.1)),
            child: const Center(
              child: CircularProgressIndicator(
                color: AppTheme.white,
                strokeWidth: 2,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          print('Error loading banner image: $imageUrl - $error');
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(color: AppTheme.white.withOpacity(0.1)),
            child: const Icon(Icons.image, size: 60, color: AppTheme.white),
          );
        },
      );
    } else {
      // Local asset image
      return Image.asset(
        imageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        alignment: Alignment.centerRight,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(color: AppTheme.white.withOpacity(0.1)),
            child: const Icon(Icons.image, size: 60, color: AppTheme.white),
          );
        },
      );
    }
  }

  Widget _buildCourseImageWidget(String imageUrl) {
    if (imageUrl.isEmpty) {
      // Show placeholder if no image URL
      return Container(
        width: double.infinity,
        height: double.infinity,
        color: AppTheme.lightGrey,
        child: Center(
          child: Icon(Icons.person, size: 60, color: AppTheme.grey),
        ),
      );
    }

    // Check if it's a network URL (http or https)
    final isNetworkImage =
        imageUrl.toLowerCase().startsWith('http://') ||
        imageUrl.toLowerCase().startsWith('https://');

    if (isNetworkImage) {
      return Image.network(
        imageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: double.infinity,
            height: double.infinity,
            color: AppTheme.lightGrey,
            child: Center(
              child: CircularProgressIndicator(
                color: AppTheme.primaryColor,
                strokeWidth: 2,
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                    : null,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          print('Error loading course image: $imageUrl - $error');
          return Container(
            width: double.infinity,
            height: double.infinity,
            color: AppTheme.lightGrey,
            child: Center(
              child: Icon(Icons.person, size: 60, color: AppTheme.grey),
            ),
          );
        },
      );
    } else {
      // Local asset image
      return Image.asset(
        imageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            color: AppTheme.lightGrey,
            child: Center(
              child: Icon(Icons.person, size: 60, color: AppTheme.grey),
            ),
          );
        },
      );
    }
  }

  Widget _buildActiveCourseSection() {
    final course = controller.activeCourse.value!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Active Courses',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFf2E5F87), Color(0xfff2F49C8)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        value: course.progress / 100,
                        strokeWidth: 6,
                        backgroundColor: AppTheme.white.withOpacity(0.3),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.yellow,
                        ),
                      ),
                    ),
                    Text(
                      '${course.progress}%',
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.title,
                        style: const TextStyle(
                          color: AppTheme.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${course.completedTests}/${course.totalTests} Tests ⭐',
                        style: TextStyle(
                          color: AppTheme.white.withOpacity(0.9),
                          fontSize: 12,
                        ),
                      ),
                      Row(
                        children: [
                          TextButton(
                            onPressed: () => Get.toNamed(AppRoutes.streak),
                            style: TextButton.styleFrom(
                              foregroundColor: AppTheme.white,
                              backgroundColor: AppTheme.white.withOpacity(0.2),
                            ),
                            child: const Text('Continue >>>>'),
                          ),
                          const SizedBox(height: 4),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              foregroundColor: AppTheme.white,
                            ),
                            child: const Text('Shift Course'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularCoursesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular Courses',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
              ),
              TextButton(onPressed: () {}, child: const Text('View all')),
            ],
          ),
          const SizedBox(height: 12),
          // Category Chips - Wrap to next line when needed
          Obx(
            () => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: controller.categories.map((category) {
                final isSelected =
                    controller.selectedCategory.value == category;
                return FilterChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (selected) => controller.selectCategory(category),
                  selectedColor: AppTheme.primaryColor,
                  labelStyle: TextStyle(
                    color: isSelected ? AppTheme.white : AppTheme.primaryColor,
                  ),
                  backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          // Course Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemCount: controller.popularCourses.length,
            itemBuilder: (context, index) {
              final course = controller.popularCourses[index];
              return _buildCourseCard(course);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(CourseModel course) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppTheme.white,
        boxShadow: [
          BoxShadow(
            color: AppTheme.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                color: AppTheme.lightGrey,
              ),
              child: Stack(
                children: [
                  // Course Image
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: _buildCourseImageWidget(course.imageUrl),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.yellow.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        course.category,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      course.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.toNamed(AppRoutes.subjects),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        minimumSize: const Size(0, 32),
                      ),
                      child: const Text(
                        'Explore More',
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveSessionSection() {
    final session = controller.liveSession.value!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.yellow.withOpacity(0.3),
              Colors.orange.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            if (session.isLive)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '• Live',
                  style: TextStyle(color: AppTheme.white, fontSize: 12),
                ),
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    session.instructor,
                    style: const TextStyle(fontSize: 14, color: AppTheme.black),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${session.sessionInfo} • ${session.date}',
                    style: TextStyle(fontSize: 12, color: AppTheme.grey),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow.withOpacity(0.8),
                foregroundColor: AppTheme.black,
              ),
              child: const Text('Join Now'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommunitySection() {
    final community = controller.community.value!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppTheme.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.people, color: AppTheme.primaryColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        community.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.black,
                        ),
                      ),
                      Text(
                        '${community.activeMembers} active members',
                        style: TextStyle(fontSize: 12, color: AppTheme.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              community.description,
              style: TextStyle(fontSize: 14, color: AppTheme.grey),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.primaryColor,
                  side: const BorderSide(color: AppTheme.primaryColor),
                ),
                child: const Text('Join Discussion'),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Stack(
                  children: List.generate(
                    3,
                    (index) => Transform.translate(
                      offset: Offset(index * 16.0, 0),
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.white, width: 2),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${community.recentPosts} recent posts',
                  style: TextStyle(fontSize: 12, color: AppTheme.grey),
                ),
                const Spacer(),
                Text(
                  'Active now',
                  style: TextStyle(fontSize: 12, color: AppTheme.primaryColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestimonialsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'What Learners Are Saying',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.testimonials.length,
              itemBuilder: (context, index) {
                final testimonial = controller.testimonials[index];
                return Container(
                  width: 300,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppTheme.white,
                            child: Text(
                              testimonial.name[0],
                              style: const TextStyle(
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            testimonial.name,
                            style: const TextStyle(
                              color: AppTheme.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(
                          5,
                          (i) => Icon(
                            Icons.star,
                            size: 16,
                            color: i < testimonial.rating.floor()
                                ? Colors.yellow
                                : Colors.yellow.withOpacity(0.3),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: Text(
                          testimonial.comment,
                          style: TextStyle(
                            color: AppTheme.white.withOpacity(0.9),
                            fontSize: 12,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Have any Questions?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'our experts can answer all your questions',
            style: TextStyle(fontSize: 14, color: AppTheme.grey),
          ),
          const SizedBox(height: 8),
          Text(
            '"How batches work?"',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: const Text('Chat with us'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primaryColor,
                    side: const BorderSide(color: AppTheme.primaryColor),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.phone_outlined),
                  label: const Text('Call us'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primaryColor,
                    side: const BorderSide(color: AppTheme.primaryColor),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        boxShadow: [
          BoxShadow(
            color: AppTheme.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HalfHorizontalOvalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Start top-left (flat)
    path.moveTo(0, 0);

    // Top edge (flat line)
    path.lineTo(size.width, 0);

    // Right edge down
    path.lineTo(size.width, size.height * 0.5);

    // Bottom half ellipse
    path.quadraticBezierTo(
      size.width,
      size.height, // control point (right bottom)
      size.width * 0.5,
      size.height, // bottom center
    );

    path.quadraticBezierTo(
      0,
      size.height, // control point (left bottom)
      0,
      size.height * 0.5,
    );

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class ConvexLeftRoundedClipper extends CustomClipper<Path> {
  final double radius;

  ConvexLeftRoundedClipper({this.radius = 16});

  @override
  Path getClip(Size size) {
    final path = Path();
    // Make the bulge much more pronounced - use a larger percentage of width
    final bulgeAmount = size.width * 0.8; // Increased bulge for visibility

    // Start from top-right corner
    path.moveTo(size.width, 0);

    // Top edge going left (straight)
    path.lineTo(0, 0);

    // Create convex curve on left side (bulges outward/to the left)
    // Using cubic bezier to create a smooth convex (S-shaped) curve
    // The curve will bulge outward to the left, creating a visible convex shape
    path.cubicTo(
      -bulgeAmount, // Control point 1 X: far left, creates outward bulge
      size.height * 0.25, // Control point 1 Y: top portion of curve
      -bulgeAmount, // Control point 2 X: far left, maintains bulge
      size.height * 0.75, // Control point 2 Y: bottom portion of curve
      0, // End X: returns to left edge at bottom
      size.height, // End Y: bottom of image
    );

    // Bottom edge (straight, going right)
    path.lineTo(size.width, size.height);

    // Right edge (straight, going up) - closes the path
    path.lineTo(size.width, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
