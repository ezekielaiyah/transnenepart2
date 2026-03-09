// lib/screens/music_explore_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/colors.dart';
import '../providers/post_provider.dart';
import '../widgets/music_post.dart';

class MusicExploreScreen extends StatefulWidget {
  const MusicExploreScreen({super.key});

  @override
  State<MusicExploreScreen> createState() => _MusicExploreScreenState();
}

class _MusicExploreScreenState extends State<MusicExploreScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  // Categories data
  final List<Map<String, dynamic>> _newReleases = [
    {'title': 'EVERYDAY', 'artist': 'Ariana Grande', 'cover': '🎵', 'color': Colors.pink},
    {'title': 'Blinding Lights', 'artist': 'The Weeknd', 'cover': '🌃', 'color': Colors.blue},
    {'title': 'Flowers', 'artist': 'Miley Cyrus', 'cover': '🌸', 'color': Colors.purple},
    {'title': 'Cruel Summer', 'artist': 'Taylor Swift', 'cover': '🌞', 'color': Colors.orange},
    {'title': 'Dance The Night', 'artist': 'Dua Lipa', 'cover': '💃', 'color': Colors.red},
    {'title': 'What Was I Made For', 'artist': 'Billie Eilish', 'cover': '🎹', 'color': Colors.teal},
  ];

  final List<Map<String, dynamic>> _pinoyMusic = [
    {'title': 'Mapa', 'artist': 'SB19', 'cover': '🇵🇭', 'color': Colors.blue},
    {'title': 'Babalik Sa\'yo', 'artist': 'Moira Dela Torre', 'cover': '💕', 'color': Colors.pink},
    {'title': 'Kathang Isip', 'artist': 'Ben&Ben', 'cover': '🎸', 'color': Colors.brown},
    {'title': 'Titig', 'artist': 'Mc Einstein', 'cover': '👀', 'color': Colors.orange},
    {'title': 'Pasilyo', 'artist': 'SunKissed Lola', 'cover': '🏛️', 'color': Colors.yellow},
    {'title': 'Ikaw Lamang', 'artist': 'Silent Sanctuary', 'cover': '🎻', 'color': Colors.purple},
  ];

  final List<Map<String, dynamic>> _popMusic = [
    {'title': 'Yes, And?', 'artist': 'Ariana Grande', 'cover': '💋', 'color': Colors.red},
    {'title': 'Lose Control', 'artist': 'Teddy Swims', 'cover': '🎤', 'color': Colors.blue},
    {'title': 'Greedy', 'artist': 'Tate McRae', 'cover': '💰', 'color': Colors.green},
    {'title': 'Water', 'artist': 'Tyla', 'cover': '💧', 'color': Colors.cyan},
    {'title': 'Houdini', 'artist': 'Dua Lipa', 'cover': '✨', 'color': Colors.purple},
    {'title': 'Is It Over Now?', 'artist': 'Taylor Swift', 'cover': '❓', 'color': Colors.pink},
  ];

  final List<Map<String, dynamic>> _hipHop = [
    {'title': 'Like That', 'artist': 'Future, Metro Boomin', 'cover': '🔥', 'color': Colors.red},
    {'title': 'Carnival', 'artist': '¥\$', 'cover': '🎪', 'color': Colors.yellow},
    {'title': 'Type Shit', 'artist': 'Travis Scott', 'cover': '💩', 'color': Colors.brown},
    {'title': 'Enough', 'artist': 'Central Cee', 'cover': '✅', 'color': Colors.green},
    {'title': 'Bandit', 'artist': 'Don Toliver', 'cover': '😷', 'color': Colors.orange},
    {'title': 'First Person Shooter', 'artist': 'J. Cole', 'cover': '🎮', 'color': Colors.blue},
  ];

  final List<Map<String, dynamic>> _equal = [
    {'title': 'vampire', 'artist': 'Olivia Rodrigo', 'cover': '🧛', 'color': Colors.red},
    {'title': 'Paint The Town Red', 'artist': 'Doja Cat', 'cover': '🎨', 'color': Colors.red},
    {'title': 'exes', 'artist': 'Tate McRae', 'cover': '💔', 'color': Colors.pink},
    {'title': 'Made For Me', 'artist': 'Muni Long', 'cover': '🎁', 'color': Colors.purple},
    {'title': 'Saturn', 'artist': 'SZA', 'cover': '🪐', 'color': Colors.indigo},
    {'title': 'On My Mama', 'artist': 'Victoria Monét', 'cover': '👑', 'color': Colors.amber},
  ];

  final List<Map<String, dynamic>> _charts = [
    {'title': 'Top 50 Global', 'description': 'Daily chart-toppers', 'cover': '🌍', 'color': Colors.blue},
    {'title': 'Top 50 Philippines', 'description': 'Pinoy favorites', 'cover': '🇵🇭', 'color': Colors.red},
    {'title': 'Viral 50', 'description': 'Hottest tracks', 'cover': '📈', 'color': Colors.green},
    {'title': 'Top Hits', 'description': 'Trending now', 'cover': '🔥', 'color': Colors.orange},
  ];

  final List<Map<String, dynamic>> _podcastCharts = [
    {'title': 'The Daily', 'host': 'The New York Times', 'cover': '📰', 'color': Colors.blue},
    {'title': 'Crime Junkie', 'host': 'Ashley Flowers', 'cover': '🔍', 'color': Colors.red},
    {'title': 'Huberman Lab', 'host': 'Andrew Huberman', 'cover': '🧠', 'color': Colors.purple},
    {'title': 'Call Her Daddy', 'host': 'Alex Cooper', 'cover': '👸', 'color': Colors.pink},
  ];

  final List<Map<String, dynamic>> _topPodcasts = [
    {'title': 'The Joe Rogan Experience', 'host': 'Joe Rogan', 'cover': '🎙️', 'color': Colors.brown},
    {'title': 'TED Talks Daily', 'host': 'TED', 'cover': '🎤', 'color': Colors.red},
    {'title': 'Stuff You Should Know', 'host': 'iHeartRadio', 'cover': '📚', 'color': Colors.green},
    {'title': 'Science Vs', 'host': 'Gimlet', 'cover': '🔬', 'color': Colors.blue},
  ];

  final List<Map<String, dynamic>> _podcastFreshFinds = [
    {'title': 'The Sporkful', 'host': 'Dan Pashman', 'cover': '🍝', 'color': Colors.orange},
    {'title': 'Heavyweight', 'host': 'Jonathan Goldstein', 'cover': '🏋️', 'color': Colors.purple},
    {'title': 'Search Engine', 'host': 'PJ Vogt', 'cover': '🔎', 'color': Colors.cyan},
    {'title': 'Normal Gossip', 'host': 'Kelsey McKinney', 'cover': '🗣️', 'color': Colors.pink},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.card,
        title: const Text(
          'Music',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.spotifyGreen,
          labelColor: AppColors.spotifyGreen,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'FOR YOU'),
            Tab(text: 'MUSIC'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildForYouTab(),
          _buildMusicTab(),
        ],
      ),
    );
  }

  // ========== FOR YOU TAB ==========
  Widget _buildForYouTab() {
    return CustomScrollView(
      slivers: [
        // Search Bar
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'What do you want to listen to?',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: AppColors.card,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: AppColors.spotifyGreen, width: 2),
                ),
              ),
            ),
          ),
        ),

        // New Releases Section
        _buildSectionHeader('New Releases'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _newReleases.length,
              itemBuilder: (context, index) {
                return _buildMusicCard(_newReleases[index]);
              },
            ),
          ),
        ),

        // Pinoy Music Section
        _buildSectionHeader('Pinoy Music'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _pinoyMusic.length,
              itemBuilder: (context, index) {
                return _buildMusicCard(_pinoyMusic[index]);
              },
            ),
          ),
        ),

        // Pop Section
        _buildSectionHeader('Pop'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _popMusic.length,
              itemBuilder: (context, index) {
                return _buildMusicCard(_popMusic[index]);
              },
            ),
          ),
        ),

        // Hip-Hop Section
        _buildSectionHeader('Hip-Hop'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _hipHop.length,
              itemBuilder: (context, index) {
                return _buildMusicCard(_hipHop[index]);
              },
            ),
          ),
        ),

        // EQUAL Section
        _buildSectionHeader('EQUAL'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _equal.length,
              itemBuilder: (context, index) {
                return _buildMusicCard(_equal[index]);
              },
            ),
          ),
        ),

        // Charts Section
        _buildSectionHeader('Charts'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _charts.length,
              itemBuilder: (context, index) {
                return _buildChartCard(_charts[index]);
              },
            ),
          ),
        ),

        // Podcast Charts Section
        _buildSectionHeader('Podcast Charts'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _podcastCharts.length,
              itemBuilder: (context, index) {
                return _buildPodcastCard(_podcastCharts[index]);
              },
            ),
          ),
        ),

        // Top Podcasts Section
        _buildSectionHeader('Top Podcasts'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _topPodcasts.length,
              itemBuilder: (context, index) {
                return _buildPodcastCard(_topPodcasts[index]);
              },
            ),
          ),
        ),

        // Podcast Fresh Finds Section
        _buildSectionHeader('Podcast Fresh Finds'),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _podcastFreshFinds.length,
              itemBuilder: (context, index) {
                return _buildPodcastCard(_podcastFreshFinds[index]);
              },
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }

  // ========== MUSIC TAB ==========
  Widget _buildMusicTab() {
    return Consumer<PostProvider>(
      builder: (context, postProvider, child) {
        final musicPosts = postProvider.posts
            .where((post) => post.postType == 'MUSIC')
            .toList();

        if (musicPosts.isEmpty) {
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
                  'No music posts yet',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Create your first music post',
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
          padding: const EdgeInsets.all(16),
          itemCount: musicPosts.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: MusicPost(post: musicPosts[index]),
            );
          },
        );
      },
    );
  }

  // ========== HELPER WIDGETS ==========
  SliverToBoxAdapter _buildSectionHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildMusicCard(Map<String, dynamic> song) {
    return GestureDetector(
      onTap: () {
        _showSongOptions(context, song);
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Album art
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: song['color'],
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    song['cover'],
                    style: const TextStyle(fontSize: 50),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.spotifyGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Song title
            Text(
              song['title'],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            // Artist
            Text(
              song['artist'],
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard(Map<String, dynamic> chart) {
    return GestureDetector(
      onTap: () {
        _showChartOptions(context, chart);
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Chart cover
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: chart['color'],
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    chart['color'],
                    chart['color'].withValues(alpha: 0.7),
                  ],
                ),
              ),
              child: Center(
                child: Text(
                  chart['cover'],
                  style: const TextStyle(fontSize: 50),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Chart title
            Text(
              chart['title'],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            // Chart description
            Text(
              chart['description'],
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPodcastCard(Map<String, dynamic> podcast) {
    return GestureDetector(
      onTap: () {
        _showPodcastOptions(context, podcast);
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Podcast cover
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: podcast['color'],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  podcast['cover'],
                  style: const TextStyle(fontSize: 50),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Podcast title
            Text(
              podcast['title'],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            // Host
            Text(
              podcast['host'],
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // ========== OPTIONS DIALOGS ==========
  void _showSongOptions(BuildContext context, Map<String, dynamic> song) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: song['color'],
                child: Text(song['cover']),
              ),
              title: Text(
                song['title'],
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                song['artist'],
                style: TextStyle(color: Colors.grey[400]),
              ),
            ),
            const Divider(color: Colors.grey),
            ListTile(
              leading: const Icon(Icons.play_circle, color: AppColors.spotifyGreen),
              title: const Text('Play now', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Playing ${song['title']}');
              },
            ),
            ListTile(
              leading: const Icon(Icons.queue_music, color: AppColors.spotifyGreen),
              title: const Text('Add to queue', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Added to queue');
              },
            ),
            ListTile(
              leading: const Icon(Icons.playlist_add, color: AppColors.spotifyGreen),
              title: const Text('Add to playlist', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showPlaylistDialog(context, song);
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite_border, color: Colors.red),
              title: const Text('Like', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Added to Liked Songs');
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showChartOptions(BuildContext context, Map<String, dynamic> chart) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: chart['color'],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(chart['cover'])),
              ),
              title: Text(
                chart['title'],
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                chart['description'],
                style: TextStyle(color: Colors.grey[400]),
              ),
            ),
            const Divider(color: Colors.grey),
            ListTile(
              leading: const Icon(Icons.play_circle, color: AppColors.spotifyGreen),
              title: const Text('Play chart', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Playing ${chart['title']}');
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, color: AppColors.spotifyGreen),
              title: const Text('Download', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Downloading chart');
              },
            ),
            ListTile(
              leading: const Icon(Icons.share, color: AppColors.spotifyGreen),
              title: const Text('Share', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Sharing options');
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showPodcastOptions(BuildContext context, Map<String, dynamic> podcast) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: podcast['color'],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(podcast['cover'])),
              ),
              title: Text(
                podcast['title'],
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                podcast['host'],
                style: TextStyle(color: Colors.grey[400]),
              ),
            ),
            const Divider(color: Colors.grey),
            ListTile(
              leading: const Icon(Icons.play_circle, color: AppColors.spotifyGreen),
              title: const Text('Play episode', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Playing ${podcast['title']}');
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, color: AppColors.spotifyGreen),
              title: const Text('Download episode', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Downloading episode');
              },
            ),
            ListTile(
              leading: const Icon(Icons.subscriptions, color: AppColors.spotifyGreen),
              title: const Text('Subscribe', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Subscribed to podcast');
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showPlaylistDialog(BuildContext context, Map<String, dynamic> song) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Add to Playlist',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.red),
              title: const Text('Liked Songs', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Added to Liked Songs');
              },
            ),
            ListTile(
              leading: Icon(Icons.queue_music, color: AppColors.spotifyGreen),
              title: const Text('New Playlist', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Create new playlist');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey[400]),
            ),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.spotifyGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}