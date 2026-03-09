import 'package:flutter/material.dart';
import '../models/post.dart';

class PostProvider with ChangeNotifier {
  final List<Post> _posts = [
    // 1. Hands reaching for the moon (Starry Night Aesthetic)
    Post(
      id: 'post_1',
      username: 'aesthetic_soul',
      userImageUrl: 'https://ui-avatars.com/api/?name=AS&background=000&color=fff',
      content: 'Reaching for the stars. ✨🌙',
      imageUrl: 'https://images.unsplash.com/photo-1534796636912-3b95b3ab5986?q=80&w=1000', // Starry night placeholder
      timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
      likes: 1540,
    ),
    // 2. Couple Dancing (Golden Hour)
    Post(
      id: 'post_2',
      username: 'love_vibes',
      userImageUrl: 'https://ui-avatars.com/api/?name=LV&background=ffcc00&color=fff',
      content: 'Golden hour with you. 💃🕺✨',
      imageUrl: 'https://images.unsplash.com/photo-1511715282680-fbf93a50e721?q=80&w=1000', // Dancing couple placeholder
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      likes: 2890,
    ),
    // 3. Couple Mirror Selfie (Heart Sign)
    Post(
      id: 'post_3',
      username: 'couple_goals',
      userImageUrl: 'https://ui-avatars.com/api/?name=CG&background=000&color=fff',
      content: 'Always and forever. 🫶🖤',
      imageUrl: 'https://images.unsplash.com/photo-1529333166437-7750a6dd5a70?q=80&w=1000', // Mirror heart placeholder
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      likes: 4210,
    ),
  ];

  List<Post> get posts => [..._posts];

  // Dahil tinanggal na ang reels, ibabalik natin ang lahat ng posts
  List<Post> get reels => [];

  void toggleLike(String id) {
    final index = _posts.indexWhere((p) => p.id == id);
    if (index >= 0) {
      if (_posts[index].isLiked) {
        _posts[index].likes--;
      } else {
        _posts[index].likes++;
      }
      _posts[index].isLiked = !_posts[index].isLiked;
      notifyListeners();
    }
  }
}
