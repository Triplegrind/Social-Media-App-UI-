enum PostType { image, video }

class Post {
  final String id;
  final String username;
  final String userImageUrl;
  final String content;
  final String? imageUrl;
  final String? videoUrl;
  final PostType type;
  final DateTime timestamp;
  int likes;
  bool isLiked;

  Post({
    required this.id,
    required this.username,
    required this.userImageUrl,
    required this.content,
    this.imageUrl,
    this.videoUrl,
    this.type = PostType.image,
    required this.timestamp,
    this.likes = 0,
    this.isLiked = false,
  });
}
