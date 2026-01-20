class AwarenessPost {
  final String id;
  final String title;
  final String description;
  final String imageUrl;

  AwarenessPost({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  factory AwarenessPost.fromFirestore(Map<String, dynamic> data) {
    return AwarenessPost(
      id: data['id'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }
}