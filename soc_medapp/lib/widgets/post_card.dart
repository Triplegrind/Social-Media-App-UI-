import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/post.dart';
import '../providers/post_provider.dart';
import './video_player_widget.dart';

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // User Info Header
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          leading: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.orange, Colors.red, Colors.purple],
              ),
            ),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 14,
                backgroundImage: NetworkImage(post.userImageUrl),
              ),
            ),
          ),
          title: Text(
            post.username,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          trailing: const Icon(Icons.more_vert, size: 20),
        ),
        // Post Content (Image or Video)
        if (post.type == PostType.video && post.videoUrl != null)
          VideoPlayerWidget(videoUrl: post.videoUrl!)
        else if (post.imageUrl != null)
          AspectRatio(
            aspectRatio: 1,
            child: Image.network(
              post.imageUrl!,
              fit: BoxFit.cover,
            ),
          )
        else
          Container(
            height: 300,
            width: double.infinity,
            color: Colors.grey[100],
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  post.content,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        // Action Buttons
        Row(
          children: [
            IconButton(
              icon: Icon(
                post.isLiked ? Icons.favorite : Icons.favorite_border,
                color: post.isLiked ? Colors.red : Colors.black,
                size: 26,
              ),
              onPressed: () {
                Provider.of<PostProvider>(context, listen: false)
                    .toggleLike(post.id);
              },
            ),
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline, size: 24),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.send_outlined, size: 24),
              onPressed: () {},
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.bookmark_border, size: 26),
              onPressed: () {},
            ),
          ],
        ),
        // Likes and Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${post.likes} likes',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(height: 5),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 13),
                  children: [
                    TextSpan(
                      text: '${post.username} ',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: post.content),
                  ],
                ),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }
}
