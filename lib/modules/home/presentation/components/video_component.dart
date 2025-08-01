import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:video_player/video_player.dart';

class VideoComponent extends StatefulWidget {
  final String url;
  const VideoComponent({super.key, required this.url});

  @override
  State<VideoComponent> createState() => _VideoComponentState();
}

class _VideoComponentState extends State<VideoComponent> {
  late final ChewieController chewieController;
  @override
  void initState() {
    print("/////////////////////////////");
    print(widget.url);
    super.initState();
  }

  @override
  void didChangeDependencies() async {
    final videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(widget.url),
    );

    chewieController = ChewieController(
      videoPlayerController: videoPlayerController,
      autoPlay: false,
      looping: false,
    );
    await videoPlayerController.initialize();
    setState(() {});

    super.didChangeDependencies();
  }

  @override
  void dispose() {
    chewieController.dispose();
    chewieController.videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child:
          chewieController.videoPlayerController.value.isInitialized
              ? Chewie(controller: chewieController)
              //TODO: make it global
              : Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: double.infinity,
                  height: 200.0, // Adjust the height as needed
                  color: Colors.white,
                ),
              ),
    );
  }
}
