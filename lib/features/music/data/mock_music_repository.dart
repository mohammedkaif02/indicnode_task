import 'package:flutter/material.dart';
import 'package:indicnode_task/features/music/models/music_playback.dart';

class MockMusicRepository {
  const MockMusicRepository();

  MusicPlaybackState fetchPlaybackState() {
    return const MusicPlaybackState(
      currentIndex: 0,
      elapsedSeconds: 94,
      isPlaying: true,
      queue: [
        MusicTrack(
          id: 'trk-1',
          title: 'Midnight Horizon',
          artist: 'ODESZA & Bettye LaVette',
          album: 'The Last Goodbye',
          durationSeconds: 234,
          primaryColor: Color(0xFFDB2777),
          secondaryColor: Color(0xFF4F46E5),
        ),
        MusicTrack(
          id: 'trk-2',
          title: 'Golden Hour',
          artist: 'Tycho',
          album: 'Weather',
          durationSeconds: 212,
          primaryColor: Color(0xFFD97706),
          secondaryColor: Color(0xFFEA580C),
        ),
        MusicTrack(
          id: 'trk-3',
          title: 'Weightless Orbit',
          artist: 'RÜFÜS DU SOL',
          album: 'Inhale / Exhale',
          durationSeconds: 268,
          primaryColor: Color(0xFF0D9488),
          secondaryColor: Color(0xFF2563EB),
        ),
      ],
    );
  }
}
