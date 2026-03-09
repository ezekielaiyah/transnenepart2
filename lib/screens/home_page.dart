import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/filter_button.dart';
import '../widgets/music_post.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/music_player_bar.dart';
import '../utils/colors.dart';
import '../providers/post_provider.dart';
import 'liked_posts_screen.dart';
import 'create_post_screen.dart';
import 'profile_screen.dart';
import 'music_explore_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedFilter = 0;
  int selectedNav = 0;

  final List<String> filters = ["ALL", "MUSIC", "THREADS", "PODCAST"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Filter Buttons
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  for (int i = 0; i < filters.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () {
                          if (filters[i] == 'MUSIC') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MusicExploreScreen(),
                              ),
                            ).then((_) {
                              setState(() {
                                selectedFilter = 0;
                              });
                              Provider.of<PostProvider>(context, listen: false)
                                  .setFilter('ALL');
                            });
                          } else {
                            setState(() {
                              selectedFilter = i;
                            });
                            Provider.of<PostProvider>(context, listen: false)
                                .setFilter(filters[i]);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: selectedFilter == i
                                ? AppColors.spotifyGreen
                                : Colors.grey[900],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            filters[i],
                            style: TextStyle(
                              color: selectedFilter == i
                                  ? Colors.black
                                  : Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: AppColors.spotifyGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.search, color: Colors.black),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: Consumer<PostProvider>(
                builder: (context, postProvider, child) {
                  final filteredPosts = postProvider.filteredPosts;

                  if (filteredPosts.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.music_note,
                            size: 80,
                            color: Colors.grey[800],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No ${filters[selectedFilter]} posts yet',
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Create your first post by tapping the + button',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: filteredPosts.length,
                    itemBuilder: (context, index) {
                      return MusicPost(post: filteredPosts[index]);
                    },
                  );
                },
              ),
            ),

            Consumer<PostProvider>(
              builder: (context, postProvider, child) {
                return postProvider.currentPlayingPost != null
                    ? const MusicPlayerBar()
                    : const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: selectedNav,
        onChanged: (index) {
          setState(() {
            selectedNav = index;

            switch (index) {
              case 0:
                break;
              case 1:
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LikedPostsScreen(),
                  ),
                ).then((_) {
                  setState(() {
                    selectedNav = 0;
                  });
                });
                break;
              case 2:
                _showAddPost();
                break;
              case 3:
                _showRepostedPosts();
                break;
              case 4:
                _showProfile();
                break;
            }
          });
        },
      ),
    );
  }

  void _showAddPost() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CreatePostScreen(),
      ),
    ).then((_) {
      setState(() {
        selectedNav = 0;
      });
    });
  }

  void _showRepostedPosts() {
    final postProvider = Provider.of<PostProvider>(context, listen: false);
    final repostCount = postProvider.getUserRepostsCount();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You have $repostCount reposted posts'),
        backgroundColor: AppColors.spotifyGreen,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfileScreen(),
      ),
    ).then((_) {
      setState(() {
        selectedNav = 0;
      });
    });
  }
}