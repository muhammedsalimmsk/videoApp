class CommunityModel {
  final String id;
  final String name;
  final int activeMembers;
  final String description;
  final int recentPosts;

  CommunityModel({
    required this.id,
    required this.name,
    required this.activeMembers,
    required this.description,
    required this.recentPosts,
  });

  factory CommunityModel.fromJson(Map<String, dynamic> json) {
    return CommunityModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      activeMembers: json['active_members'] ?? json['activeMembers'] ?? 0,
      description: json['description'] ?? '',
      recentPosts: json['recent_posts'] ?? json['recentPosts'] ?? 0,
    );
  }
}

