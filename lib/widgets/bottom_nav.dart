// lib/widgets/bottom_nav.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/colors.dart';
import '../providers/post_provider.dart';

class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onChanged;

  const BottomNav({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<PostProvider>(
      builder: (context, postProvider, child) {
        final repostCount = postProvider.getUserRepostsCount();

        return Container(
          height: 65,
          color: AppColors.spotifyGreen,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              navIcon(Icons.home, 0, 'Home'),

              // Likes icon - WALANG BADGE
              navIcon(Icons.favorite, 1, 'Likes'),

              navIcon(Icons.add_circle, 2, 'Add'),

              // Reposts icon - MAY BADGE PA RIN
              Stack(
                clipBehavior: Clip.none,
                children: [
                  navIcon(Icons.repeat, 3, 'Reposts'),
                  if (repostCount > 0)
                    Positioned(
                      top: -2,
                      right: -2,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.black, width: 1),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          repostCount > 9 ? '9+' : repostCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),

              navIcon(Icons.person, 4, 'Profile'),
            ],
          ),
        );
      },
    );
  }

  Widget navIcon(IconData icon, int index, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(
            icon,
            size: 30,
            color: selectedIndex == index ? Colors.white : Colors.black,
          ),
          onPressed: () => onChanged(index),
        ),
        if (selectedIndex == index)
          Container(
            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }
}