// lib/screens/create_post_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/colors.dart';
import '../providers/post_provider.dart';
import '../services/auth_service.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _songTitleController = TextEditingController();
  final _artistController = TextEditingController();
  final _captionController = TextEditingController();

  bool _isPosting = false;
  String? _selectedPostType = 'MUSIC';

  // Mock Spotify data - Pwede mong palitan ng actual Spotify API later
  final List<Map<String, String>> _mockSpotifySongs = [
    {
      'title': 'Blinding Lights',
      'artist': 'The Weeknd',
      'album': 'After Hours',
      'cover': '🎵',
    },
    {
      'title': 'Flowers',
      'artist': 'Miley Cyrus',
      'album': 'Endless Summer Vacation',
      'cover': '🌸',
    },
    {
      'title': 'EVERYDAY',
      'artist': 'Ariana Grande',
      'album': 'Sweetener',
      'cover': '✨',
    },
    {
      'title': 'Cruel Summer',
      'artist': 'Taylor Swift',
      'album': 'Lover',
      'cover': '🌞',
    },
    {
      'title': 'Dance The Night',
      'artist': 'Dua Lipa',
      'album': 'Barbie Soundtrack',
      'cover': '💃',
    },
  ];

  final List<Map<String, String>> _mockSpotifyPodcasts = [
    {
      'title': 'The Joe Rogan Experience',
      'host': 'Joe Rogan',
      'cover': '🎙️',
    },
    {
      'title': 'Call Her Daddy',
      'host': 'Alex Cooper',
      'cover': '👸',
    },
    {
      'title': 'Crime Junkie',
      'host': 'Ashley Flowers',
      'cover': '🔍',
    },
    {
      'title': 'TED Talks Daily',
      'host': 'TED',
      'cover': '🎤',
    },
  ];

  @override
  void dispose() {
    _songTitleController.dispose();
    _artistController.dispose();
    _captionController.dispose();
    super.dispose();
  }

  // 🎵 NEW: Function to open Spotify search
  void _openSpotifySearch() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildSpotifySearchSheet(),
    );
  }

  // 🎵 NEW: Spotify Search Sheet
  Widget _buildSpotifySearchSheet() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.spotifyGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.music_note,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Search on Spotify',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search for songs, podcasts, or artists...',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: AppColors.spotifyGreen, width: 2),
                ),
              ),
              onChanged: (value) {
                // Implement search logic here
              },
            ),
          ),
          const SizedBox(height: 16),

          // Quick Filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildFilterChip('Songs', true),
                const SizedBox(width: 8),
                _buildFilterChip('Podcasts', false),
                const SizedBox(width: 8),
                _buildFilterChip('Artists', false),
                const SizedBox(width: 8),
                _buildFilterChip('Playlists', false),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Results
          Expanded(
            child: _selectedPostType == 'PODCAST'
                ? _buildPodcastResults()
                : _buildSongResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.spotifyGreen : Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildSongResults() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _mockSpotifySongs.length,
      itemBuilder: (context, index) {
        final song = _mockSpotifySongs[index];
        return _buildSongTile(
          title: song['title']!,
          artist: song['artist']!,
          album: song['album']!,
          cover: song['cover']!,
        );
      },
    );
  }

  Widget _buildPodcastResults() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _mockSpotifyPodcasts.length,
      itemBuilder: (context, index) {
        final podcast = _mockSpotifyPodcasts[index];
        return _buildPodcastTile(
          title: podcast['title']!,
          host: podcast['host']!,
          cover: podcast['cover']!,
        );
      },
    );
  }

  Widget _buildSongTile({
    required String title,
    required String artist,
    required String album,
    required String cover,
  }) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            cover,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        '$artist • $album',
        style: const TextStyle(color: Colors.grey),
      ),
      trailing: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.spotifyGreen.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.play_arrow,
          color: AppColors.spotifyGreen,
          size: 20,
        ),
      ),
      onTap: () {
        // Piliin ang kanta at balik sa form
        _songTitleController.text = title;
        _artistController.text = artist;
        Navigator.pop(context);

        // Show confirmation
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Selected: $title - $artist'),
            backgroundColor: AppColors.spotifyGreen,
            duration: const Duration(seconds: 1),
          ),
        );
      },
    );
  }

  Widget _buildPodcastTile({
    required String title,
    required String host,
    required String cover,
  }) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            cover,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        host,
        style: const TextStyle(color: Colors.grey),
      ),
      trailing: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.spotifyGreen.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.mic,
          color: AppColors.spotifyGreen,
          size: 20,
        ),
      ),
      onTap: () {
        // Piliin ang podcast at balik sa form
        _songTitleController.text = title;
        _artistController.text = host;
        Navigator.pop(context);

        // Show confirmation
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Selected: $title - $host'),
            backgroundColor: AppColors.spotifyGreen,
            duration: const Duration(seconds: 1),
          ),
        );
      },
    );
  }

  // ===== FIXED: ITO ANG BAGONG _handleCreatePost METHOD =====
  Future<void> _handleCreatePost() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isPosting = true);

    final postProvider = Provider.of<PostProvider>(context, listen: false);
    final authService = Provider.of<AuthService>(context, listen: false);

    // Get current user info
    final currentUser = authService.currentUser;
    final username = currentUser?['username'] ?? '@currentuser';

    // FIXED: Kunin ang unang letter para sa avatar
    String userAvatar;
    if (username.length > 1) {
      if (username.startsWith('@')) {
        // Kapag may @, kunin ang next character
        userAvatar = username.length > 1 ? username[1].toUpperCase() : 'U';
      } else {
        // Kapag walang @, kunin ang unang character
        userAvatar = username[0].toUpperCase();
      }
    } else {
      userAvatar = 'U';
    }

    // Create the new post
    postProvider.createPost(
      songTitle: _songTitleController.text.trim(),
      artist: _artistController.text.trim(),
      caption: _captionController.text.trim().isNotEmpty
          ? _captionController.text.trim()
          : null,
      username: username,
      userAvatar: userAvatar,
      postType: _selectedPostType,
    );

    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: AppColors.spotifyGreen),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Post created successfully!',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          backgroundColor: AppColors.card,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.card,
        title: const Text(
          'Create New Post',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _isPosting ? null : _handleCreatePost,
            child: Text(
              'Post',
              style: TextStyle(
                color: _isPosting ? Colors.grey : AppColors.spotifyGreen,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Post Type Selector
              Text(
                'Post Type',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _buildPostTypeChip('MUSIC', Icons.music_note),
                  const SizedBox(width: 8),
                  _buildPostTypeChip('THREAD', Icons.chat),
                  const SizedBox(width: 8),
                  _buildPostTypeChip('PODCAST', Icons.mic),
                ],
              ),
              const SizedBox(height: 24),

              // Song/Content Title
              Text(
                _selectedPostType == 'PODCAST' ? 'Podcast Title' : 'Song Title',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _songTitleController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration(
                  hint: _selectedPostType == 'PODCAST'
                      ? 'Enter podcast title'
                      : 'Enter song title',
                  icon: _selectedPostType == 'PODCAST'
                      ? Icons.mic
                      : Icons.music_note,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Artist/Host
              if (_selectedPostType != 'THREAD') ...[
                Text(
                  _selectedPostType == 'PODCAST' ? 'Host/Creator' : 'Artist',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _artistController,
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration(
                    hint: _selectedPostType == 'PODCAST'
                        ? 'Enter host name'
                        : 'Enter artist name',
                    icon: Icons.person,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter ${_selectedPostType == 'PODCAST' ? 'host' : 'artist'} name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
              ],

              // Caption
              Text(
                'Caption',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _captionController,
                style: const TextStyle(color: Colors.white),
                maxLines: 5,
                maxLength: 280,
                decoration: _inputDecoration(
                  hint: 'What\'s on your mind?',
                  icon: Icons.edit,
                ).copyWith(
                  counterStyle: const TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 20),

              // Spotify Search Button
              GestureDetector(
                onTap: _openSpotifySearch,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColors.spotifyGreen.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search,
                            color: AppColors.spotifyGreen,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Search on Spotify',
                            style: TextStyle(
                              color: AppColors.spotifyGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Find and add song details automatically',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostTypeChip(String type, IconData icon) {
    final isSelected = _selectedPostType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedPostType = type;
            // Clear artist field if switching to THREAD
            if (type == 'THREAD') {
              _artistController.clear();
            }
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.spotifyGreen : AppColors.card,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected ? AppColors.spotifyGreen : Colors.grey[800]!,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.black : Colors.white,
                size: 18,
              ),
              const SizedBox(width: 4),
              Text(
                type,
                style: TextStyle(
                  color: isSelected ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({required String hint, required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      prefixIcon: Icon(icon, color: Colors.grey),
      filled: true,
      fillColor: AppColors.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: AppColors.spotifyGreen, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }
}