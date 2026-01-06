class LiveSessionModel {
  final String id;
  final String title;
  final String instructor;
  final String sessionInfo;
  final String date;
  final bool isLive;

  LiveSessionModel({
    required this.id,
    required this.title,
    required this.instructor,
    required this.sessionInfo,
    required this.date,
    this.isLive = false,
  });

  factory LiveSessionModel.fromJson(Map<String, dynamic> json) {
    return LiveSessionModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      instructor: json['instructor'] ?? '',
      sessionInfo: json['session_info'] ?? json['sessionInfo'] ?? '',
      date: json['date'] ?? '',
      isLive: json['is_live'] ?? json['isLive'] ?? false,
    );
  }
}

