class CourseModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String category;
  final int progress;
  final int totalTests;
  final int completedTests;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.category,
    this.progress = 0,
    this.totalTests = 0,
    this.completedTests = 0,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      category: json['category'] ?? '',
      progress: json['progress'] ?? 0,
      totalTests: json['total_tests'] ?? json['totalTests'] ?? 0,
      completedTests: json['completed_tests'] ?? json['completedTests'] ?? 0,
    );
  }
}

