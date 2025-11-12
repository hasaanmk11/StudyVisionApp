import 'package:flutter/material.dart';
import 'package:flutter_sound/public/flutter_sound_player.dart';

class AudioMessageWidget extends StatefulWidget {
  final String audioUrl;
  const AudioMessageWidget({super.key, required this.audioUrl});

  @override
  State<AudioMessageWidget> createState() => AudioMessageWidgetState();
}

class AudioMessageWidgetState extends State<AudioMessageWidget> {
  final FlutterSoundPlayer _player = FlutterSoundPlayer();
  final ValueNotifier<bool> _isPlaying = ValueNotifier(false);
  final ValueNotifier<Duration> _currentPosition = ValueNotifier(Duration.zero);
  final ValueNotifier<Duration> _totalDuration = ValueNotifier(Duration.zero);

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    await _player.openPlayer();

    _player.setSubscriptionDuration(const Duration(milliseconds: 100));

    _player.onProgress!.listen((event) {
      _currentPosition.value = event.position;
      _totalDuration.value = event.duration;
    });
  }

  @override
  void dispose() {
    _player.closePlayer();
    _isPlaying.dispose();
    _currentPosition.dispose();
    _totalDuration.dispose();
    super.dispose();
  }

  void _togglePlayPause() async {
    if (_isPlaying.value) {
      await _player.pausePlayer();
      _isPlaying.value = false;
    } else {
      await _player.startPlayer(
        fromURI: widget.audioUrl,
        whenFinished: () {
          _isPlaying.value = false;
          _currentPosition.value = Duration.zero;
        },
      );
      _isPlaying.value = true;
    }
  }

  void _seekToPosition(double value) async {
    final position = Duration(
        milliseconds: (value * _totalDuration.value.inMilliseconds).round());
    await _player.seekToPlayer(position);
    _currentPosition.value = position;
  }

  void _skipBackward() async {
    final newPosition = _currentPosition.value - const Duration(seconds: 10);
    final clampedPosition =
        newPosition.isNegative ? Duration.zero : newPosition;
    await _player.seekToPlayer(clampedPosition);
    _currentPosition.value = clampedPosition;
  }

  void _skipForward() async {
    final newPosition = _currentPosition.value + const Duration(seconds: 10);
    final clampedPosition =
        newPosition > _totalDuration.value ? _totalDuration.value : newPosition;
    await _player.seekToPlayer(clampedPosition);
    _currentPosition.value = clampedPosition;
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isPlaying,
      builder: (context, isPlaying, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.replay_10, color: Colors.white),
                  onPressed: _skipBackward,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  iconSize: 20,
                ),
                const SizedBox(width: 4),
                IconButton(
                  icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white),
                  onPressed: _togglePlayPause,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 4),
                IconButton(
                  icon: const Icon(Icons.forward_10, color: Colors.white),
                  onPressed: _skipForward,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  iconSize: 20,
                ),
                const SizedBox(width: 8),
                const Text("Audio", style: TextStyle(color: Colors.white)),
              ],
            ),
            const SizedBox(height: 4),
            ValueListenableBuilder<Duration>(
              valueListenable: _currentPosition,
              builder: (context, currentPos, _) {
                return ValueListenableBuilder<Duration>(
                  valueListenable: _totalDuration,
                  builder: (context, totalDur, _) {
                    final progress = totalDur.inMilliseconds > 0
                        ? currentPos.inMilliseconds / totalDur.inMilliseconds
                        : 0.0;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 180,
                          child: SliderTheme(
                            data: SliderThemeData(
                              trackHeight: 3,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 6,
                              ),
                              overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 12,
                              ),
                              activeTrackColor: Colors.white,
                              inactiveTrackColor:
                                  Colors.white.withValues(alpha: 0.3),
                              thumbColor: Colors.white,
                              overlayColor: Colors.white.withValues(alpha: 0.2),
                            ),
                            child: Slider(
                              value: progress.clamp(0.0, 1.0),
                              onChanged: (value) {
                                _seekToPosition(value);
                              },
                              min: 0.0,
                              max: 1.0,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: 180,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _formatDuration(currentPos),
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 11),
                              ),
                              Text(
                                _formatDuration(totalDur),
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}
