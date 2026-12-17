import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../models/music_playback.dart';
import 'album_artwork.dart';

class MusicDetailSheet extends StatelessWidget {
  const MusicDetailSheet({
    super.key,
    required this.playback,
    required this.onTogglePlay,
    required this.onPrevious,
    required this.onNext,
    required this.onSelectTrack,
  });

  final MusicPlaybackState playback;
  final VoidCallback onTogglePlay;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final ValueChanged<int> onSelectTrack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final track = playback.currentTrack;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    onPrevious();
                    Navigator.pop(context);
                  },
                  iconSize: 32,
                  icon: const Icon(Icons.skip_previous_rounded),
                ),
                const SizedBox(width: AppSpacing.md),
                IconButton.filled(
                  onPressed: () {
                    onTogglePlay();
                    Navigator.pop(context);
                  },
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
                  onPressed: () {
                    onNext();
                    Navigator.pop(context);
                  },
                  iconSize: 32,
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
                onTap: () {
                  onSelectTrack(i);
                  Navigator.pop(context);
                },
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
  }
}
