// lib/providers/post_provider.dart
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/post_model.dart';

class PostProvider extends ChangeNotifier {
  List<PostModel> _posts = [];
  PostModel? _currentPlayingPost;
  final List<PostModel> _userReposts = [];
  final List<PostModel> _userLikedPosts = [];

  String _currentFilter = 'ALL';
  bool _isPlaying = false;
  double _currentProgress = 0.0;
  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = const Duration(seconds: 180);

  // Audio Player
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlayerInitialized = false;

  List<PostModel> get posts => _posts;
  PostModel? get currentPlayingPost => _currentPlayingPost;
  List<PostModel> get userReposts => _userReposts;
  List<PostModel> get userLikedPosts => _userLikedPosts;
  String get currentFilter => _currentFilter;
  bool get isPlaying => _isPlaying;
  double get currentProgress => _currentProgress;
  Duration get currentPosition => _currentPosition;
  Duration get totalDuration => _totalDuration;
  AudioPlayer get audioPlayer => _audioPlayer;

  List<PostModel> get filteredPosts {
    if (_currentFilter == 'ALL') {
      return _posts;
    }
    return _posts.where((post) => post.postType == _currentFilter).toList();
  }

  PostProvider() {
    _loadMockPosts();
    _initAudioPlayer();
  }

  void _initAudioPlayer() {
    // Listen to position changes
    _audioPlayer.onPositionChanged.listen((position) {
      if (_isPlaying) {
        _currentPosition = position;
        _currentProgress = _totalDuration.inMilliseconds > 0
            ? position.inMilliseconds / _totalDuration.inMilliseconds
            : 0.0;
        notifyListeners();
      }
    });

    // Listen when song completes
    _audioPlayer.onPlayerComplete.listen((event) {
      _onSongComplete();
    });

    _isPlayerInitialized = true;
  }

  void _onSongComplete() {
    _isPlaying = false;
    if (_currentPlayingPost != null) {
      final index = _posts.indexWhere((p) => p.id == _currentPlayingPost!.id);
      if (index != -1) {
        _posts[index] = _posts[index].copyWith(isPlaying: false);
      }
    }
    _currentPlayingPost = null;
    _currentPosition = Duration.zero;
    _currentProgress = 0.0;
    notifyListeners();
  }

  void _stopPlayback() {
    _isPlaying = false;
    if (_currentPlayingPost != null) {
      final index = _posts.indexWhere((p) => p.id == _currentPlayingPost!.id);
      if (index != -1) {
        _posts[index] = _posts[index].copyWith(isPlaying: false);
      }
    }
    _currentPlayingPost = null;
    _currentPosition = Duration.zero;
    _currentProgress = 0.0;
    _audioPlayer.stop();
    notifyListeners();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void setFilter(String filter) {
    _currentFilter = filter;
    notifyListeners();
  }

  void _loadMockPosts() {
    _posts = [
      PostModel(
        id: '1',
        username: '@mateo',
        userAvatar: 'M',
        songTitle: 'Lalim',
        artist: 'MATÉO',
        caption: 'Bagong kanta! 🎵',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        postType: 'MUSIC',
        likes: 0,
        comments: 12,
        reposts: 5,
        commentsList: [
          Comment(
            id: 'c1',
            username: '@fan1',
            userAvatar: 'F',
            text: 'Ganda ng kanta! 🔥',
            timestamp: DateTime.now().subtract(const Duration(minutes: 20)),
            likes: 0,
            replies: [
              Reply(
                id: 'r1',
                username: '@mateo',
                userAvatar: 'M',
                text: 'Salamat! 💚',
                timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
                likes: 0,
              ),
            ],
          ),
        ],
      ),
      PostModel(
        id: '2',
        username: '@danielcaesar',
        userAvatar: 'D',
        songTitle: 'Who Knows',
        artist: 'Daniel Caesar',
        caption: 'New track',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        postType: 'MUSIC',
        likes: 0,
        comments: 8,
        reposts: 3,
        commentsList: [],
      ),
      PostModel(
        id: '3',
        username: '@brunomars',
        userAvatar: 'B',
        songTitle: 'Risk It All',
        artist: 'Bruno Mars',
        caption: 'Out now!',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        postType: 'MUSIC',
        likes: 0,
        comments: 15,
        reposts: 7,
        commentsList: [],
      ),
    ];
  }

  void createPost({
    required String songTitle,
    required String artist,
    String? caption,
    required String username,
    required String userAvatar,
    String? postType,
  }) {
    final newPost = PostModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      userAvatar: userAvatar,
      songTitle: songTitle,
      artist: artist,
      caption: caption,
      timestamp: DateTime.now(),
      postType: postType ?? 'MUSIC',
      likes: 0,
      comments: 0,
      reposts: 0,
      isLiked: false,
      isPlaying: false,
      isReposted: false,
      commentsList: [],
    );

    _posts.insert(0, newPost);
    notifyListeners();
  }

  // ===== ADD COMMENT METHODS =====
  void addComment(String postId, String text, {String? replyToCommentId}) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];

      if (replyToCommentId != null) {
        // This is a reply to a comment
        final commentIndex = post.commentsList.indexWhere((c) => c.id == replyToCommentId);
        if (commentIndex != -1) {
          final comment = post.commentsList[commentIndex];
          final newReply = Reply(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            username: '@currentuser',
            userAvatar: 'C',
            text: text,
            timestamp: DateTime.now(),
          );
          comment.replies.add(newReply);
        }
      } else {
        // This is a new comment
        final newComment = Comment(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          username: '@currentuser',
          userAvatar: 'C',
          text: text,
          timestamp: DateTime.now(),
        );
        _posts[index] = post.copyWith(
          comments: post.comments + 1,
          commentsList: [...post.commentsList, newComment],
        );
      }
      notifyListeners();
    }
  }

  // ===== TOGGLE COMMENT LIKE =====
  void toggleCommentLike(String postId, String commentId) {
    final postIndex = _posts.indexWhere((p) => p.id == postId);
    if (postIndex != -1) {
      final post = _posts[postIndex];
      final commentIndex = post.commentsList.indexWhere((c) => c.id == commentId);
      if (commentIndex != -1) {
        final comment = post.commentsList[commentIndex];
        if (comment.isLiked) {
          comment.likes--;
          comment.isLiked = false;
        } else {
          comment.likes++;
          comment.isLiked = true;
        }
        notifyListeners();
      }
    }
  }

  // ===== TOGGLE REPLY LIKE =====
  void toggleReplyLike(String postId, String commentId, String replyId) {
    final postIndex = _posts.indexWhere((p) => p.id == postId);
    if (postIndex != -1) {
      final post = _posts[postIndex];
      final commentIndex = post.commentsList.indexWhere((c) => c.id == commentId);
      if (commentIndex != -1) {
        final comment = post.commentsList[commentIndex];
        final replyIndex = comment.replies.indexWhere((r) => r.id == replyId);
        if (replyIndex != -1) {
          final reply = comment.replies[replyIndex];
          if (reply.isLiked) {
            reply.likes--;
            reply.isLiked = false;
          } else {
            reply.likes++;
            reply.isLiked = true;
          }
          notifyListeners();
        }
      }
    }
  }

  // ===== CREATE REPOST =====
  void createRepost(String originalPostId, {String? quote}) {
    final index = _posts.indexWhere((p) => p.id == originalPostId);
    if (index != -1) {
      final originalPost = _posts[index];

      final repostPost = PostModel(
        id: 'repost_${DateTime.now().millisecondsSinceEpoch}',
        username: '@currentuser',
        userAvatar: 'C',
        songTitle: originalPost.songTitle,
        artist: originalPost.artist,
        caption: quote ?? 'Reposted from ${originalPost.username}',
        timestamp: DateTime.now(),
        postType: originalPost.postType,
        reposts: 0,
        isReposted: false,
        commentsList: [],
      );

      _posts.insert(0, repostPost);

      _posts[index] = originalPost.copyWith(
        isReposted: true,
        reposts: originalPost.reposts + 1,
      );

      _userReposts.add(_posts[index]);
      notifyListeners();
    }
  }

  // ===== MUSIC PLAYBACK METHODS - FIXED FOR WEB =====
  Future<void> togglePlay(String postId) async {
    if (!_isPlayerInitialized) {
      _initAudioPlayer();
    }

    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];

      // If music lang ang pwedeng i-play
      if (post.postType != 'MUSIC') {
        ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
          const SnackBar(
            content: Text('Only music posts can be played'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // If same post ang pinindot
      if (_currentPlayingPost != null && _currentPlayingPost!.id == postId) {
        // Toggle play/pause
        if (_isPlaying) {
          await _audioPlayer.pause();
          _isPlaying = false;
        } else {
          await _audioPlayer.resume();
          _isPlaying = true;
        }

        _posts[index] = post.copyWith(isPlaying: _isPlaying);
        notifyListeners();
        return;
      }

      // If ibang post naman
      // Stop current playback
      if (_currentPlayingPost != null) {
        final currentIndex = _posts.indexWhere((p) => p.id == _currentPlayingPost!.id);
        if (currentIndex != -1) {
          _posts[currentIndex] = _posts[currentIndex].copyWith(isPlaying: false);
        }
        await _audioPlayer.stop();
      }

      // ===== FIXED: Working audio URLs para sa web =====
      try {
        String audioUrl;

        // Ito ay mga working audio files na gumagana sa web
        if (post.id == '1') {
          // Sample 1 - Chimes (maikli lang)
          audioUrl = 'https://www2.cs.uic.edu/~i101/SoundFiles/Chimes.wav';
        } else if (post.id == '2') {
          // Sample 2 - Star Wars theme
          audioUrl = 'https://www2.cs.uic.edu/~i101/SoundFiles/StarWars60.wav';
        } else {
          // Sample 3 - Imperial March
          audioUrl = 'https://www2.cs.uic.edu/~i101/SoundFiles/ImperialMarch60.wav';
        }

        print('Playing audio from: $audioUrl');

        // I-play ang audio
        await _audioPlayer.play(UrlSource(audioUrl));

        // Kunin ang duration
        final duration = await _audioPlayer.getDuration();
        if (duration != null) {
          _totalDuration = duration;
          print('Duration: $_totalDuration');
        }

        _isPlaying = true;
        _currentPlayingPost = post;
        _posts[index] = post.copyWith(isPlaying: true);
        _currentPosition = Duration.zero;
        _currentProgress = 0.0;

        notifyListeners();

      } catch (e) {
        print('Error playing audio: $e');

        // Pag may error, mag-try ng backup URL
        try {
          // Backup URL - ibang format
          String backupUrl = 'https://actions.google.com/sounds/v1/alarms/beep_short.ogg';
          await _audioPlayer.play(UrlSource(backupUrl));

          _isPlaying = true;
          _currentPlayingPost = post;
          _posts[index] = post.copyWith(isPlaying: true);
          _currentPosition = Duration.zero;
          _currentProgress = 0.0;

          notifyListeners();
        } catch (e2) {
          print('Backup also failed: $e2');
          ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
            SnackBar(
              content: Text('Cannot play audio: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Future<void> playPause() async {
    if (_currentPlayingPost != null) {
      if (_isPlaying) {
        await _audioPlayer.pause();
        _isPlaying = false;
      } else {
        await _audioPlayer.resume();
        _isPlaying = true;
      }
      notifyListeners();
    }
  }

  Future<void> seekTo(double progress) async {
    if (_currentPlayingPost != null) {
      _currentProgress = progress.clamp(0.0, 1.0);
      _currentPosition = Duration(
        milliseconds: (_totalDuration.inMilliseconds * _currentProgress).round(),
      );
      await _audioPlayer.seek(_currentPosition);
      notifyListeners();
    }
  }

  Future<void> skipToNext() async {
    if (_currentPlayingPost != null) {
      final musicPosts = _posts.where((p) => p.postType == 'MUSIC').toList();
      final currentIndex = musicPosts.indexWhere((p) => p.id == _currentPlayingPost!.id);

      if (currentIndex < musicPosts.length - 1) {
        await togglePlay(musicPosts[currentIndex + 1].id);
      }
    }
  }

  Future<void> skipToPrevious() async {
    if (_currentPlayingPost != null) {
      final musicPosts = _posts.where((p) => p.postType == 'MUSIC').toList();
      final currentIndex = musicPosts.indexWhere((p) => p.id == _currentPlayingPost!.id);

      if (currentIndex > 0) {
        await togglePlay(musicPosts[currentIndex - 1].id);
      }
    }
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
    _stopPlayback();
  }

  // ===== LIKE AND REPOST METHODS =====
  void toggleLike(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];
      if (post.isLiked) {
        _posts[index] = post.copyWith(isLiked: false);
        _userLikedPosts.removeWhere((p) => p.id == postId);
      } else {
        _posts[index] = post.copyWith(isLiked: true);
        _userLikedPosts.add(_posts[index]);
      }
      notifyListeners();
    }
  }

  void toggleRepost(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];
      if (post.isReposted) {
        _posts[index] = post.copyWith(
          isReposted: false,
          reposts: post.reposts - 1,
        );
        _userReposts.removeWhere((p) => p.id == postId);
      } else {
        _posts[index] = post.copyWith(
          isReposted: true,
          reposts: post.reposts + 1,
        );
        _userReposts.add(_posts[index]);
      }
      notifyListeners();
    }
  }

  int getUserRepostsCount() {
    return _userReposts.length;
  }

  int getUserLikedCount() {
    return _userLikedPosts.length;
  }
}

// Add this at the bottom of the file
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();