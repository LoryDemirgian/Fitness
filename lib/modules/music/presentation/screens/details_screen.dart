import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/modules/music/presentation/screens/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:gymify/modules/music/domain/entities/music_entity.dart';

import 'package:rxdart/rxdart.dart';

class DetailsScreen extends StatefulWidget {
  final MusicEntity song;
  const DetailsScreen({super.key, required this.song});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final AudioPlayer _player = AudioService.player;
  double _volume = 1.0;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      await _player.setUrl(widget.song.fileUrl);
      _player.play();
    } catch (e) {
      print("حدث خطأ أثناء تشغيل الملف الصوتي: $e");
    }
  }

  Stream<PositionData> get _positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
        _player.positionStream,
        _player.bufferedPositionStream,
        _player.durationStream,
        (position, bufferedPosition, duration) =>
            PositionData(position, bufferedPosition, duration ?? Duration.zero),
      );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.network(widget.song.image),
          SizedBox(height: 40.h),
          Center(
            child: StreamBuilder<PlayerState>(
              stream: _player.playerStateStream,
              builder: (context, snapshot) {
                final state = snapshot.data;
                final playing = state?.playing ?? false;

                return IconButton(
                  icon: Icon(playing ? Icons.pause : Icons.play_arrow),
                  iconSize: 64,
                  onPressed: () {
                    if (playing) {
                      _player.pause();
                    } else {
                      _player.play();
                    }
                  },
                );
              },
            ),
          ),
          StreamBuilder<PositionData>(
            stream: _positionDataStream,
            builder: (context, snapshot) {
              final positionData = snapshot.data;
              return SeekBar(
                duration: positionData?.duration ?? Duration.zero,
                position: positionData?.position ?? Duration.zero,
                bufferedPosition:
                    positionData?.bufferedPosition ?? Duration.zero,
                onChangeEnd: _player.seek,
              );
            },
          ),

          SizedBox(height: 20.h),

          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Icon(Icons.volume_down),
          //     Slider(
          //       value: _volume,
          //       min: 0.0,
          //       max: 1.0,
          //       onChanged: (value) {
          //         setState(() {
          //           _volume = value;
          //           _player.setVolume(_volume);
          //         });
          //       },
          //     ),
          //     Icon(Icons.volume_up),
          //   ],
          // ),
          SizedBox(height: 20.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Loop
              IconButton(
                icon: Icon(
                  _player.loopMode == LoopMode.one
                      ? Icons.repeat_one
                      : _player.loopMode == LoopMode.all
                      ? Icons.repeat
                      : Icons.repeat, // default gray
                  color:
                      _player.loopMode == LoopMode.off
                          ? Colors.grey
                          : Colors.blue,
                ),
                onPressed: () {
                  setState(() {
                    _player.setLoopMode(
                      _player.loopMode == LoopMode.off
                          ? LoopMode.all
                          : _player.loopMode == LoopMode.all
                          ? LoopMode.one
                          : LoopMode.off,
                    );
                  });
                },
              ),

              // Shuffle
              IconButton(
                icon: Icon(
                  Icons.shuffle,
                  color: _player.shuffleModeEnabled ? Colors.blue : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    _player.setShuffleModeEnabled(!_player.shuffleModeEnabled);
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PositionData {
  final Duration position;
  final Duration bufferedPosition;
  final Duration duration;

  PositionData(this.position, this.bufferedPosition, this.duration);
}

class SeekBar extends StatelessWidget {
  final Duration duration;
  final Duration position;
  final Duration bufferedPosition;
  final ValueChanged<Duration>? onChanged;
  final ValueChanged<Duration>? onChangeEnd;

  const SeekBar({
    Key? key,
    required this.duration,
    required this.position,
    required this.bufferedPosition,
    this.onChanged,
    this.onChangeEnd,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double bufferedValue = bufferedPosition.inMilliseconds.toDouble().clamp(
      0.0,
      duration.inMilliseconds.toDouble(),
    );
    double currentValue = position.inMilliseconds.toDouble().clamp(
      0.0,
      duration.inMilliseconds.toDouble(),
    );

    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.0),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 12.0),
          ),
          child: Stack(
            children: [
              // Buffered bar (background)
              Slider(
                min: 0.0,
                max: duration.inMilliseconds.toDouble(),
                value: bufferedValue,
                onChanged: null,
                activeColor: Colors.grey.shade400,
                inactiveColor: Colors.grey.shade300,
              ),
              // Main slider
              Slider(
                min: 0.0,
                max: duration.inMilliseconds.toDouble(),
                value: currentValue,
                onChanged: (value) {
                  if (onChanged != null) {
                    onChanged!(Duration(milliseconds: value.round()));
                  }
                },
                onChangeEnd: (value) {
                  if (onChangeEnd != null) {
                    onChangeEnd!(Duration(milliseconds: value.round()));
                  }
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_formatDuration(position), style: TextStyle(fontSize: 12)),
              Text(_formatDuration(duration), style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }
}
