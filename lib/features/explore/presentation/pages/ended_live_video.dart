import 'package:app/core/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class EndedLiveVideo extends StatefulWidget {
  final String videoUrl;

  const EndedLiveVideo({super.key, required this.videoUrl});

  @override
  State<EndedLiveVideo> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<EndedLiveVideo> {
  late final VideoPlayerController _videoController;
  ChewieController? _chewieController;
  final ValueNotifier<bool> _isLoading = ValueNotifier(true);

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      _videoController = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoUrl),
      );

      await _videoController.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
        allowPlaybackSpeedChanging: true,
        allowMuting: true,
        aspectRatio: _videoController.value.aspectRatio,
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.blueAccent,
          handleColor: Colors.white,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.lightBlueAccent,
        ),
      );

      _isLoading.value = false;
    } catch (e) {
      debugPrint("❌ Error loading video: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error loading video: $e")),
        );
      }
    }
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chewieController?.dispose();
    _isLoading.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: buildAppBar(context, "Recorded session"),
      body: Center(
        child: ValueListenableBuilder<bool>(
          valueListenable: _isLoading,
          builder: (context, isLoading, _) {
            if (isLoading) {
              return const CircularProgressIndicator(color: Colors.white);
            }
            return AspectRatio(
              aspectRatio: _videoController.value.aspectRatio,
              child: Chewie(controller: _chewieController!),
            );
          },
        ),
      ),
    );
  }
}
