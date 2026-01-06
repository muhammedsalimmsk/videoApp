class VideoModel {
  final String id;
  final String title;
  final String description;
  final String videoUrl;
  final String thumbnailUrl;
  final bool isCompleted;
  final bool isLocked;
  final int duration;
  final String status;
  final String icon;
  final bool hasPlayButton;

  VideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    this.thumbnailUrl = '',
    this.isCompleted = false,
    this.isLocked = false,
    this.duration = 0,
    this.status = '',
    this.icon = '',
    this.hasPlayButton = false,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    final status = json['status']?.toString().toLowerCase() ?? '';
    final isCompleted = status == 'completed';
    final isLocked = status == 'locked';

    return VideoModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      videoUrl: json['video_url'] ?? json['videoUrl'] ?? '',
      thumbnailUrl: json['thumbnail_url'] ?? json['thumbnailUrl'] ?? '',
      isCompleted: isCompleted,
      isLocked: isLocked,
      duration: json['duration'] ?? 0,
      status: status,
      icon: json['icon'] ?? '',
      hasPlayButton: json['has_play_button'] ?? json['hasPlayButton'] ?? false,
    );
  }
}

