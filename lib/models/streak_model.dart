class StreakModule {
  final String name;
  final String description;

  StreakModule({
    required this.name,
    required this.description,
  });

  factory StreakModule.fromJson(Map<String, dynamic> json) {
    return StreakModule(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class StreakTopic {
  final String title;
  final List<StreakModule> modules;

  StreakTopic({
    required this.title,
    required this.modules,
  });

  factory StreakTopic.fromJson(Map<String, dynamic> json) {
    return StreakTopic(
      title: json['title'] ?? '',
      modules: json['modules'] != null
          ? (json['modules'] as List)
              .map((module) => StreakModule.fromJson(module as Map<String, dynamic>))
              .toList()
          : [],
    );
  }
}

class StreakDay {
  final int id;
  final int dayNumber;
  final String label;
  final bool isCompleted;
  final bool isCurrent;
  final StreakTopic topic;

  StreakDay({
    required this.id,
    required this.dayNumber,
    required this.label,
    required this.isCompleted,
    required this.isCurrent,
    required this.topic,
  });

  factory StreakDay.fromJson(Map<String, dynamic> json) {
    return StreakDay(
      id: json['id'] ?? 0,
      dayNumber: json['day_number'] ?? 0,
      label: json['label'] ?? '',
      isCompleted: json['is_completed'] ?? false,
      isCurrent: json['is_current'] ?? false,
      topic: StreakTopic.fromJson(json['topic'] as Map<String, dynamic>),
    );
  }
}

class StreakModel {
  final int currentDay;
  final int totalDays;
  final List<StreakDay> days;

  StreakModel({
    required this.currentDay,
    required this.totalDays,
    required this.days,
  });

  factory StreakModel.fromJson(Map<String, dynamic> json) {
    return StreakModel(
      currentDay: json['current_day'] ?? 0,
      totalDays: json['total_days'] ?? 0,
      days: json['days'] != null
          ? (json['days'] as List)
              .map((day) => StreakDay.fromJson(day as Map<String, dynamic>))
              .toList()
          : [],
    );
  }
}
