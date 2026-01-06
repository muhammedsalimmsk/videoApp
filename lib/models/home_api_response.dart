class HomeApiResponse {
  final UserData user;
  final List<BannerData> heroBanners;
  final ActiveCourseData? activeCourse;
  final List<PopularCourseCategory> popularCourses;
  final LiveSessionData? liveSession;
  final CommunityData? community;
  final List<TestimonialData> testimonials;
  final SupportData support;

  HomeApiResponse({
    required this.user,
    required this.heroBanners,
    this.activeCourse,
    required this.popularCourses,
    this.liveSession,
    this.community,
    required this.testimonials,
    required this.support,
  });

  factory HomeApiResponse.fromJson(Map<String, dynamic> json) {
    return HomeApiResponse(
      user: UserData.fromJson(json['user'] ?? {}),
      heroBanners: (json['hero_banners'] as List<dynamic>?)
              ?.map((e) => BannerData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      activeCourse: json['active_course'] != null
          ? ActiveCourseData.fromJson(json['active_course'])
          : null,
      popularCourses: (json['popular_courses'] as List<dynamic>?)
              ?.map((e) => PopularCourseCategory.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      liveSession: json['live_session'] != null
          ? LiveSessionData.fromJson(json['live_session'])
          : null,
      community: json['community'] != null
          ? CommunityData.fromJson(json['community'])
          : null,
      testimonials: (json['testimonials'] as List<dynamic>?)
              ?.map((e) => TestimonialData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      support: SupportData.fromJson(json['support'] ?? {}),
    );
  }
}

class UserData {
  final String name;
  final String greeting;
  final StreakData streak;

  UserData({
    required this.name,
    required this.greeting,
    required this.streak,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      name: json['name'] ?? '',
      greeting: json['greeting'] ?? '',
      streak: StreakData.fromJson(json['streak'] ?? {}),
    );
  }
}

class StreakData {
  final int days;
  final String icon;

  StreakData({
    required this.days,
    required this.icon,
  });

  factory StreakData.fromJson(Map<String, dynamic> json) {
    return StreakData(
      days: json['days'] ?? 0,
      icon: json['icon'] ?? '🔥',
    );
  }
}

class BannerData {
  final int id;
  final String title;
  final String image;
  final bool isActive;

  BannerData({
    required this.id,
    required this.title,
    required this.image,
    required this.isActive,
  });

  factory BannerData.fromJson(Map<String, dynamic> json) {
    return BannerData(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }
}

class ActiveCourseData {
  final int id;
  final String title;
  final int progress;
  final int testsCompleted;
  final int totalTests;

  ActiveCourseData({
    required this.id,
    required this.title,
    required this.progress,
    required this.testsCompleted,
    required this.totalTests,
  });

  factory ActiveCourseData.fromJson(Map<String, dynamic> json) {
    return ActiveCourseData(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      progress: json['progress'] ?? 0,
      testsCompleted: json['tests_completed'] ?? 0,
      totalTests: json['total_tests'] ?? 0,
    );
  }
}

class PopularCourseCategory {
  final int id;
  final String name;
  final List<CourseItem> courses;

  PopularCourseCategory({
    required this.id,
    required this.name,
    required this.courses,
  });

  factory PopularCourseCategory.fromJson(Map<String, dynamic> json) {
    return PopularCourseCategory(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      courses: (json['courses'] as List<dynamic>?)
              ?.map((e) => CourseItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class CourseItem {
  final int id;
  final String title;
  final String image;
  final String action;

  CourseItem({
    required this.id,
    required this.title,
    required this.image,
    required this.action,
  });

  factory CourseItem.fromJson(Map<String, dynamic> json) {
    return CourseItem(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      action: json['action'] ?? '',
    );
  }
}

class LiveSessionData {
  final int id;
  final bool isLive;
  final String title;
  final InstructorData instructor;
  final SessionDetailsData sessionDetails;
  final String action;

  LiveSessionData({
    required this.id,
    required this.isLive,
    required this.title,
    required this.instructor,
    required this.sessionDetails,
    required this.action,
  });

  factory LiveSessionData.fromJson(Map<String, dynamic> json) {
    return LiveSessionData(
      id: json['id'] ?? 0,
      isLive: json['is_live'] ?? false,
      title: json['title'] ?? '',
      instructor: InstructorData.fromJson(json['instructor'] ?? {}),
      sessionDetails: SessionDetailsData.fromJson(json['session_details'] ?? {}),
      action: json['action'] ?? '',
    );
  }
}

class InstructorData {
  final String name;

  InstructorData({required this.name});

  factory InstructorData.fromJson(Map<String, dynamic> json) {
    return InstructorData(name: json['name'] ?? '');
  }
}

class SessionDetailsData {
  final int sessionNumber;
  final String date;
  final String time;

  SessionDetailsData({
    required this.sessionNumber,
    required this.date,
    required this.time,
  });

  factory SessionDetailsData.fromJson(Map<String, dynamic> json) {
    return SessionDetailsData(
      sessionNumber: json['session_number'] ?? 0,
      date: json['date'] ?? '',
      time: json['time'] ?? '',
    );
  }
}

class CommunityData {
  final int id;
  final String name;
  final int activeMembers;
  final String description;
  final RecentActivityData recentActivity;
  final String action;

  CommunityData({
    required this.id,
    required this.name,
    required this.activeMembers,
    required this.description,
    required this.recentActivity,
    required this.action,
  });

  factory CommunityData.fromJson(Map<String, dynamic> json) {
    return CommunityData(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      activeMembers: json['active_members'] ?? 0,
      description: json['description'] ?? '',
      recentActivity: RecentActivityData.fromJson(json['recent_activity'] ?? {}),
      action: json['action'] ?? '',
    );
  }
}

class RecentActivityData {
  final int recentPosts;
  final String status;
  final List<MemberAvatar> recentMembers;

  RecentActivityData({
    required this.recentPosts,
    required this.status,
    required this.recentMembers,
  });

  factory RecentActivityData.fromJson(Map<String, dynamic> json) {
    return RecentActivityData(
      recentPosts: json['recent_posts'] ?? 0,
      status: json['status'] ?? '',
      recentMembers: (json['recent_members'] as List<dynamic>?)
              ?.map((e) => MemberAvatar.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class MemberAvatar {
  final int id;
  final String avatar;

  MemberAvatar({required this.id, required this.avatar});

  factory MemberAvatar.fromJson(Map<String, dynamic> json) {
    return MemberAvatar(
      id: json['id'] ?? 0,
      avatar: json['avatar'] ?? '',
    );
  }
}

class TestimonialData {
  final int id;
  final LearnerData learner;
  final String review;
  final bool isActive;

  TestimonialData({
    required this.id,
    required this.learner,
    required this.review,
    required this.isActive,
  });

  factory TestimonialData.fromJson(Map<String, dynamic> json) {
    return TestimonialData(
      id: json['id'] ?? 0,
      learner: LearnerData.fromJson(json['learner'] ?? {}),
      review: json['review'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }
}

class LearnerData {
  final String name;
  final String avatar;

  LearnerData({required this.name, required this.avatar});

  factory LearnerData.fromJson(Map<String, dynamic> json) {
    return LearnerData(
      name: json['name'] ?? '',
      avatar: json['avatar'] ?? '',
    );
  }
}

class SupportData {
  final String title;
  final String description;
  final String exampleQuestion;
  final String illustration;
  final List<SupportAction> actions;

  SupportData({
    required this.title,
    required this.description,
    required this.exampleQuestion,
    required this.illustration,
    required this.actions,
  });

  factory SupportData.fromJson(Map<String, dynamic> json) {
    return SupportData(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      exampleQuestion: json['example_question'] ?? '',
      illustration: json['illustration'] ?? '',
      actions: (json['actions'] as List<dynamic>?)
              ?.map((e) => SupportAction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class SupportAction {
  final String type;
  final String label;
  final String icon;

  SupportAction({
    required this.type,
    required this.label,
    required this.icon,
  });

  factory SupportAction.fromJson(Map<String, dynamic> json) {
    return SupportAction(
      type: json['type'] ?? '',
      label: json['label'] ?? '',
      icon: json['icon'] ?? '',
    );
  }
}

