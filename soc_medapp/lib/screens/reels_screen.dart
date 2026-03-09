import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/post_provider.dart';
import '../widgets/video_player_widget.dart';

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reels = Provider.of<PostProvider>(context).reels;

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: reels.length,
        itemBuilder: (context, index) {
          final reel = reels[index];
          return Stack(
            children: [
              // Full Screen Video
              if (reel.videoUrl != null)
                VideoPlayerWidget(
                  videoUrl: reel.videoUrl!,
                  isReel: true,
                ),
              
              // Overlay Content
              Positioned(
                bottom: 20,
                left: 10,
                right: 60,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundImage: NetworkImage(reel.userImageUrl),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          reel.username,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            'Follow',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      reel.content,
                      style: const TextStyle(color: Colors.white),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Side Actions
              Positioned(
                bottom: 20,
                right: 10,
                child: Column(
                  children: [
                    _ReelAction(icon: Icons.favorite_border, label: '${reel.likes}'),
                    const _ReelAction(icon: Icons.chat_bubble_outline, label: '123'),
                    const _ReelAction(icon: Icons.send_outlined, label: ''),
                    const _ReelAction(icon: Icons.more_vert, label: ''),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ReelAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ReelAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          if (label.isNotEmpty)
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
        ],
      ),
    );
  }
}
