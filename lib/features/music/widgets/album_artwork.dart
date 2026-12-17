import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';
import '../models/music_playback.dart';

/// Crisp procedural album artwork widget so cover art renders instantaneously
/// and reliably offline at any display density.
class AlbumArtwork extends StatelessWidget {
  const AlbumArtwork({
    super.key,
    required this.track,
    this.size = 56,
  });

  final MusicTrack track;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm + 2),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [track.primaryColor, track.secondaryColor],
        ),
        boxShadow: [
          BoxShadow(
            color: track.primaryColor.withValues(alpha: 0.28),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size * 0.62,
            height: size * 0.62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.28),
                width: 1.5,
              ),
            ),
          ),
          Icon(
            Icons.music_note_rounded,
            color: Colors.white.withValues(alpha: 0.92),
            size: size * 0.36,
          ),
        ],
      ),
    );
  }
}
