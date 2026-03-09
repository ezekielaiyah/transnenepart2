import 'package:flutter/foundation.dart';

class PostModel {
  final String id;
  final String username;
  final String userAvatar;
  final String songTitle;
  final String artist;
  final String? caption;
  final DateTime timestamp;
  final String postType;
  int likes;
  int comments;
  int reposts;
  bool isLiked;
  bool isPlaying;
  bool isReposted;
  List<Comment> commentsList;

  PostModel({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.songTitle,
    required this.artist,
    this.caption,
    required this.timestamp,
    this.postType = 'MUSIC',
    this.likes = 0,
    this.comments = 0,
    this.reposts = 0,
    this.isLiked = false,
    this.isPlaying = false,
    this.isReposted = false,
    List<Comment>? commentsList,
  }) : commentsList = commentsList ?? [];

  PostModel copyWith({
    String? id,
    String? username,
    String? userAvatar,
    String? songTitle,
    String? artist,
    String? caption,
    DateTime? timestamp,
    String? postType,
    int? likes,
    int? comments,
    int? reposts,
    bool? isLiked,
    bool? isPlaying,
    bool? isReposted,
    List<Comment>? commentsList,
  }) {
    return PostModel(
      id: id ?? this.id,
      username: username ?? this.username,
      userAvatar: userAvatar ?? this.userAvatar,
      songTitle: songTitle ?? this.songTitle,
      artist: artist ?? this.artist,
      caption: caption ?? this.caption,
      timestamp: timestamp ?? this.timestamp,
      postType: postType ?? this.postType,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      reposts: reposts ?? this.reposts,
      isLiked: isLiked ?? this.isLiked,
      isPlaying: isPlaying ?? this.isPlaying,
      isReposted: isReposted ?? this.isReposted,
      commentsList: commentsList ?? this.commentsList,
    );
  }
}

class Comment {
  final String id;
  final String username;
  final String userAvatar;
  final String text;
  final DateTime timestamp;
  int likes;
  bool isLiked;
  List<Reply> replies;

  Comment({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.text,
    required this.timestamp,
    this.likes = 0,
    this.isLiked = false,
    List<Reply>? replies,
  }) : replies = replies ?? [];
}

class Reply {
  final String id;
  final String username;
  final String userAvatar;
  final String text;
  final DateTime timestamp;
  int likes;
  bool isLiked;

  Reply({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.text,
    required this.timestamp,
    this.likes = 0,
    this.isLiked = false,
  });
}