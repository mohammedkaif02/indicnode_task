import 'package:flutter/material.dart';
import 'package:indicnode_task/core/services/service_module.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/features/music/data/mock_music_repository.dart';
import 'package:indicnode_task/features/music/models/music_playback.dart';
import 'package:indicnode_task/features/music/widgets/music_card.dart';
import 'package:indicnode_task/features/music/widgets/music_detail_sheet.dart';

class MusicModule extends DashboardServiceModule {
  MusicModule({MockMusicRepository? repository})
    : _repository = repository ?? const MockMusicRepository() {
    _playback = _repository.fetchPlaybackState();
  }

  final MockMusicRepository _repository;
  late MusicPlaybackState _playback;

  MusicPlaybackState get playback => _playback;

  @override
  String get id => 'music';

  @override
  String get title => 'Music & Entertainment';

  @override
  String get categoryLabel => 'Music';

  @override
  IconData get icon => Icons.headphones_rounded;

  @override
  Color get accentColor => AppColors.musicAccent;

  @override
  ServicePriority get priority => ServicePriority.normal;

  @override
  bool get hasTimeSensitiveUpdate => false;

  @override
  String get quickSummary =>
      '${_playback.isPlaying ? "Playing" : "Paused"}: ${_playback.currentTrack.title} — ${_playback.currentTrack.artist}';

  void togglePlayPause() {
    _playback = _playback.copyWith(isPlaying: !_playback.isPlaying);
    notifyListeners();
  }

  void nextTrack() {
    final nextIndex = (_playback.currentIndex + 1) % _playback.queue.length;
    _playback = _playback.copyWith(
      currentIndex: nextIndex,
      elapsedSeconds: 0,
      isPlaying: true,
    );
    notifyListeners();
  }

  void previousTrack() {
    final prevIndex =
        (_playback.currentIndex - 1 + _playback.queue.length) %
        _playback.queue.length;
    _playback = _playback.copyWith(
      currentIndex: prevIndex,
      elapsedSeconds: 0,
      isPlaying: true,
    );
    notifyListeners();
  }

  void selectTrack(int index) {
    if (index < 0 || index >= _playback.queue.length) return;
    _playback = _playback.copyWith(
      currentIndex: index,
      elapsedSeconds: 0,
      isPlaying: true,
    );
    notifyListeners();
  }

  @override
  Future<void> refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _playback = _repository.fetchPlaybackState();
    notifyListeners();
  }

  @override
  Widget buildCard(BuildContext context) {
    return MusicCard(
      playback: _playback,
      onTogglePlay: togglePlayPause,
      onPrevious: previousTrack,
      onNext: nextTrack,
      onTap: () => openDetails(context),
    );
  }

  @override
  void openDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => MusicDetailSheet(module: this),
    );
  }
}
