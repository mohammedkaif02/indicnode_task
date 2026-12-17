import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/service_card.dart';
import 'package:indicnode_task/core/widgets/status_badge.dart';
import 'package:indicnode_task/features/music/models/music_playback.dart';
import 'package:indicnode_task/features/music/widgets/album_artwork.dart';

class MusicCard extends StatelessWidget {
  const MusicCard({
    super.key,
    required this.playback,
    required this.onTogglePlay,
    required this.onPrevious,
    required this.onNext,
    required this.onTap,
  });

  final MusicPlaybackState playback;
  final VoidCallback onTogglePlay;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final track = playback.currentTrack;

    return ServiceCard(
      title: 'Music & Entertainment',
      subtitle: track.album,
      icon: Icons.headphones_rounded,
      accentColor: AppColors.musicAccent,
      onTap: onTap,
      semanticLabel:
          'Music: ${track.title} by ${track.artist}, ${playback.isPlaying ? "Playing" : "Paused"}',
      badge: StatusBadge(
        label: playback.isPlaying ? 'Playing' : 'Paused',
        color: AppColors.musicAccent,
        showLiveDot: playback.isPlaying,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AlbumArtwork(track: track, size: 56),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track.title,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      track.artist,
                      style: theme.textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              _ControlButton(
                icon: Icons.skip_previous_rounded,
                tooltip: 'Previous track',
                onPressed: onPrevious,
              ),
              _PlayPauseButton(
                isPlaying: playback.isPlaying,
                onPressed: onTogglePlay,
              ),
              _ControlButton(
                icon: Icons.skip_next_rounded,
                tooltip: 'Next track',
                onPressed: onNext,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            child: LinearProgressIndicator(
              value: playback.progress,
              minHeight: 4,
              backgroundColor: AppColors.musicAccent.withValues(alpha: 0.16),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.musicAccent,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(playback.formattedElapsed, style: theme.textTheme.bodySmall),
              Text(
                playback.formattedDuration,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 22),
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
    );
  }
}

class _PlayPauseButton extends StatelessWidget {
  const _PlayPauseButton({required this.isPlaying, required this.onPressed});

  final bool isPlaying;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      tooltip: isPlaying ? 'Pause' : 'Play',
      style: IconButton.styleFrom(
        backgroundColor: AppColors.musicAccent,
        foregroundColor: Colors.white,
        minimumSize: const Size(42, 42),
      ),
      icon: Icon(
        isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
        size: 22,
      ),
    );
  }
}
