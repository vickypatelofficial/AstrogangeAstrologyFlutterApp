import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';

import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
// Assuming you have this widget that plays video using a videoId

import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoListScreen extends StatefulWidget {
  final String categoryId;
  final String title;

  const VideoListScreen(
      {super.key, required this.categoryId, required this.title});

  @override
  State<VideoListScreen> createState() => _VideoListScreenState();
}

class _VideoListScreenState extends State<VideoListScreen> {
  @override
  void initState() {
    super.initState();

    // Fetch the gallery data after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchGallary('video', widget.categoryId);
    });
  }

  // Function to refresh data
  Future<void> _refreshData() async {
    // Trigger the refresh operation
    await Provider.of<ApiProvider>(context, listen: false)
        .fetchGallary('video', widget.categoryId);
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(widget.title),
      ),
      body: Consumer<ApiProvider>(builder: (context, provider, _) {
        var data = provider.gallaryResponse.data;

        if (data == null || provider.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        } else {
          return RefreshIndicator(
            onRefresh: _refreshData,
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final videoId = data[index].video;
                if (videoId == null) {
                  return Container(
                    padding: const EdgeInsets.all(16),
                    child: Text("No video available"),
                  );
                }
                return VideoPlayerScreen(videoId: videoId);
              },
            ),
          );
        }
      }),
    ));
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final String videoId;

  const VideoPlayerScreen({Key? key, required this.videoId}) : super(key: key);

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  String? videoId;

  @override
  void initState() {
    super.initState();

    videoId = YoutubePlayer.convertUrlToId("${widget.videoId}");
    _controller = YoutubePlayerController(
      initialVideoId: videoId!,
      flags: YoutubePlayerFlags(
          hideControls: false,
          enableCaption: true,
          autoPlay: false,
          mute: false,
          hideThumbnail: false),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10, top: 10, left: 10, right: 10),
      height: 200,
      width: 200,
      child: YoutubePlayer(
        controller: _controller, // Use the initialized controller here
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.amber,
        progressColors: const ProgressBarColors(
          playedColor: Colors.amber,
          handleColor: Colors.amberAccent,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose the controller when the widget is disposed
    super.dispose();
  }
}
