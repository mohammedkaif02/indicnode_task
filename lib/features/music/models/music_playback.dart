import 'package:flutter/material.dart';

@immutable
class MusicTrack {
  const MusicTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.durationSeconds,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final String id;
  final String title;
  final String artist;
  final String album;
  final int durationSeconds;
  final Color primaryColor;
  final Color secondaryColor;
}

@immutable
class MusicPlaybackState {
  const MusicPlaybackState({
    required this.queue,
    required this.currentIndex,
    required this.elapsedSeconds,
    required this.isPlaying,
  });

  final List<MusicTrack> queue;
  final int currentIndex;
  final int elapsedSeconds;
  final bool isPlaying;

  MusicTrack get currentTrack => queue[currentIndex];

  double get progress => currentTrack.durationSeconds > 0
      ? (elapsedSeconds / currentTrack.durationSeconds).clamp(0.0, 1.0)
      : 0.0;

  String get formattedElapsed => _formatDuration(elapsedSeconds);
  String get formattedDuration => _formatDuration(currentTrack.durationSeconds);

  static String _formatDuration(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  MusicPlaybackState copyWith({
    int? currentIndex,
    int? elapsedSeconds,
    bool? isPlaying,
  }) {
    return MusicPlaybackState(
      queue: queue,
      currentIndex: currentIndex ?? this.currentIndex,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}
