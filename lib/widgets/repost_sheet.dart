// lib/widgets/repost_sheet.dart
import 'package:flutter/material.dart';
import '../utils/colors.dart';

class RepostSheet extends StatelessWidget {
  final VoidCallback onRepost;
  final VoidCallback onQuote;

  const RepostSheet({
    super.key,
    required this.onRepost,
    required this.onQuote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Repost',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Share this with your followers',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),

          // Repost option with indicator
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.spotifyGreen.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.repeat,
                color: AppColors.spotifyGreen,
              ),
            ),
            title: const Text(
              'Repost',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text(
              'Share this post to your feed',
              style: TextStyle(color: Colors.grey),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.spotifyGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                '1 click',
                style: TextStyle(
                  color: AppColors.spotifyGreen,
                  fontSize: 10,
                ),
              ),
            ),
            onTap: () {
              onRepost();
              Navigator.pop(context);
            },
          ),

          // Quote post option
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.spotifyGreen.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.format_quote,
                color: AppColors.spotifyGreen,
              ),
            ),
            title: const Text(
              'Quote Post',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text(
              'Add a comment before reposting',
              style: TextStyle(color: Colors.grey),
            ),
            onTap: () {
              onQuote();
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}