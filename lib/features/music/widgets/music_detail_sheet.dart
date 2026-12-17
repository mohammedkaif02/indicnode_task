import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/dashboard_bottom_sheet.dart';
import 'package:indicnode_task/features/music/music_module.dart';
import 'package:indicnode_task/features/music/widgets/album_artwork.dart';

class MusicDetailSheet extends StatelessWidget {
  const MusicDetailSheet({super.key, required this.module});

  final MusicModule module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: module,
      builder: (context, _) {
        final playback = module.playback;
        final track = playback.currentTrack;

        return DashboardBottomSheet(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AlbumArtwork(track: track, size: 72),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(track.title, style: theme.textTheme.titleLarge),
                          const SizedBox(height: 2),
                          Text(track.artist, style: theme.textTheme.bodyMedium),
                          Text(track.album, style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: LinearProgressIndicator(
                    value: playback.progress,
                    minHeight: 5,
                    backgroundColor: AppColors.musicAccent.withValues(
                      alpha: 0.16,
                    ),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.musicAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      playback.formattedElapsed,
                      style: theme.textTheme.bodySmall,
                    ),
                    Text(
                      playback.formattedDuration,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: module.previousTrack,
                      iconSize: 32,
                      tooltip: 'Previous track',
                      icon: const Icon(Icons.skip_previous_rounded),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    IconButton.filled(
                      onPressed: module.togglePlayPause,
                      tooltip: playback.isPlaying ? 'Pause' : 'Play',
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.musicAccent,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(56, 56),
                      ),
                      iconSize: 30,
                      icon: Icon(
                        playback.isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    IconButton(
                      onPressed: module.nextTrack,
                      iconSize: 32,
                      tooltip: 'Next track',
                      icon: const Icon(Icons.skip_next_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text('Up Next', style: theme.textTheme.titleSmall),
                const SizedBox(height: AppSpacing.xs),
                for (int i = 0; i < playback.queue.length; i++)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    onTap: () => module.selectTrack(i),
                    leading: AlbumArtwork(track: playback.queue[i], size: 40),
                    title: Text(
                      playback.queue[i].title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: i == playback.currentIndex
                            ? AppColors.musicAccent
                            : null,
                      ),
                    ),
                    subtitle: Text(playback.queue[i].artist),
                    trailing: i == playback.currentIndex
                        ? const Icon(
                            Icons.equalizer_rounded,
                            color: AppColors.musicAccent,
                          )
                        : null,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
