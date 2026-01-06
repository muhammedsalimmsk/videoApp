class TestimonialModel {
  final String id;
  final String name;
  final String comment;
  final double rating;
  final String avatarUrl;

  TestimonialModel({
    required this.id,
    required this.name,
    required this.comment,
    required this.rating,
    required this.avatarUrl,
  });

  factory TestimonialModel.fromJson(Map<String, dynamic> json) {
    return TestimonialModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      comment: json['comment'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      avatarUrl: json['avatar_url'] ?? json['avatarUrl'] ?? '',
    );
  }
}

