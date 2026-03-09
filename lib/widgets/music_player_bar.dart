// lib/widgets/music_player_bar.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/colors.dart';
import '../providers/post_provider.dart';

class MusicPlayerBar extends StatelessWidget {
  const MusicPlayerBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostProvider>(
      builder: (context, postProvider, child) {
        final currentSong = postProvider.currentPlayingPost;

        if (currentSong == null) {
          return const SizedBox.shrink();
        }

        return Container(
          height: 90,
          decoration: BoxDecoration(
            color: AppColors.card,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            children: [
              // Progress bar
              Slider(
                value: postProvider.currentProgress,
                onChanged: (value) {
                  postProvider.seekTo(value);
                },
                min: 0.0,
                max: 1.0,
                activeColor: AppColors.spotifyGreen,
                inactiveColor: Colors.grey[800],
              ),

              Expanded(
                child: Row(
                  children: [
                    // Album art / thumbnail
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.pink,
                      ),
                      child: Center(
                        child: Text(
                          currentSong.userAvatar,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    // Song info
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentSong.songTitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              currentSong.artist,
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 12,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            // Time indicator
                            Row(
                              children: [
                                Text(
                                  _formatDuration(postProvider.currentPosition),
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 10,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  _formatDuration(postProvider.totalDuration),
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Playback controls
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.skip_previous,
                            color: Colors.white,
                            size: 28,
                          ),
                          onPressed: () {
                            postProvider.skipToPrevious();
                          },
                        ),
                        IconButton(
                          icon: Icon(
                            postProvider.isPlaying ? Icons.pause_circle : Icons.play_circle,
                            color: AppColors.spotifyGreen,
                            size: 36,
                          ),
                          onPressed: () {
                            postProvider.playPause();
                          },
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.skip_next,
                            color: Colors.white,
                            size: 28,
                          ),
                          onPressed: () {
                            postProvider.skipToNext();
                          },
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}