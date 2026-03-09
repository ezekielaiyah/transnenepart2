// lib/widgets/music_post.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/colors.dart';
import '../models/post_model.dart';
import '../providers/post_provider.dart';
import 'comments_sheet.dart';
import 'repost_sheet.dart';
import '../screens/quote_post_screen.dart';

class MusicPost extends StatelessWidget {
  final PostModel post;

  const MusicPost({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostProvider>(
      builder: (context, postProvider, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar with post type indicator
              Stack(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: _getAvatarColor(post.postType),
                    child: Text(
                      post.userAvatar,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  if (post.postType == 'MUSIC')
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppColors.spotifyGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.music_note,
                          color: Colors.black,
                          size: 12,
                        ),
                      ),
                    ),
                  if (post.postType == 'THREAD')
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.chat,
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                    ),
                  if (post.postType == 'PODCAST')
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.mic,
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 12),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Username and timestamp
                    Row(
                      children: [
                        Text(
                          post.username,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _getTimeAgo(post.timestamp),
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    // Title and artist
                    Text(
                      post.songTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      post.artist,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),

                    // Caption (if any)
                    if (post.caption != null && post.caption!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          post.caption!,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],

                    const SizedBox(height: 12),

                    // Action buttons
                    Row(
                      children: [
                        // ===== FIXED: Play button with async =====
                        if (post.postType == 'MUSIC')
                          IconButton(
                            icon: Icon(
                              post.isPlaying ? Icons.pause_circle : Icons.play_circle,
                              color: post.isPlaying ? AppColors.spotifyGreen : Colors.white,
                              size: 32,
                            ),
                            onPressed: () async {
                              await postProvider.togglePlay(post.id);
                            },
                          ),

                        // Like button
                        IconButton(
                          icon: Icon(
                            post.isLiked ? Icons.favorite : Icons.favorite_border,
                            color: post.isLiked ? Colors.red : Colors.white,
                            size: 24,
                          ),
                          onPressed: () {
                            postProvider.toggleLike(post.id);
                          },
                        ),

                        // Comment button
                        IconButton(
                          icon: const Icon(Icons.chat_bubble_outline, size: 24),
                          onPressed: () => _showCommentsSheet(context),
                        ),

                        // Repost button
                        IconButton(
                          icon: Icon(
                            post.isReposted ? Icons.repeat : Icons.repeat_outlined,
                            color: post.isReposted ? AppColors.spotifyGreen : Colors.white,
                            size: 24,
                          ),
                          onPressed: () => _showRepostSheet(context),
                        ),
                      ],
                    ),

                    // Mini player indicator (for currently playing music)
                    if (post.isPlaying && post.postType == 'MUSIC')
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.spotifyGreen.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.play_arrow,
                              color: AppColors.spotifyGreen,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Now Playing',
                              style: TextStyle(
                                color: AppColors.spotifyGreen,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getAvatarColor(String postType) {
    switch (postType) {
      case 'MUSIC':
        return Colors.pink;
      case 'THREAD':
        return Colors.blue;
      case 'PODCAST':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'now';
    }
  }

  void _showCommentsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CommentsSheet(
        postId: post.id,
        comments: post.commentsList,
      ),
    );
  }

  void _showRepostSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => RepostSheet(
        onRepost: () {
          Provider.of<PostProvider>(context, listen: false).toggleRepost(post.id);
          Navigator.pop(context);
        },
        onQuote: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuotePostScreen(originalPost: post),
            ),
          );
        },
      ),
    );
  }
}