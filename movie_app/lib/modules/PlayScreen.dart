// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
//
// class VideoScreen extends StatefulWidget {
//   const VideoScreen({super.key});
//
//   @override
//   State<VideoScreen> createState() => _VideoScreenState();
// }
//
// class _VideoScreenState extends State<VideoScreen> {
//   late VideoPlayerController _controller;
//   bool showControls = true;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = VideoPlayerController.network(
//       "http://172.20.10.9:8000/storage/video/movie1.MOV",
//     )
//       ..initialize().then((_) {
//         setState(() {});
//         _controller.play(); // auto play 🔥
//       })
//       ..setLooping(true);
//   }
//
//   void toggleControls() {
//     setState(() {
//       showControls = !showControls;
//     });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: _controller.value.isInitialized
//           ? GestureDetector(
//         onTap: toggleControls,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             // 🎥 Video
//             Center(
//               child: AspectRatio(
//                 aspectRatio: _controller.value.aspectRatio,
//                 child: VideoPlayer(_controller),
//               ),
//             ),
//
//             // ▶️ Play / Pause button
//             if (showControls)
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _controller.value.isPlaying
//                         ? _controller.pause()
//                         : _controller.play();
//                   });
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.black45,
//                     shape: BoxShape.circle,
//                   ),
//                   padding: const EdgeInsets.all(15),
//                   child: Icon(
//                     _controller.value.isPlaying
//                         ? Icons.pause
//                         : Icons.play_arrow,
//                     size: 50,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//
//             // ⬇ Bottom Controls
//             if (showControls)
//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 right: 0,
//                 child: Column(
//                   children: [
//                     // ⏱ Progress bar
//                     VideoProgressIndicator(
//                       _controller,
//                       allowScrubbing: true,
//                       colors: VideoProgressColors(
//                         playedColor: Colors.red,
//                         bufferedColor: Colors.grey,
//                         backgroundColor: Colors.white24,
//                       ),
//                     ),
//
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 5),
//                       child: Row(
//                         children: [
//                           // 🔊 Volume
//                           IconButton(
//                             onPressed: () {
//                               setState(() {
//                                 _controller.setVolume(
//                                     _controller.value.volume > 0 ? 0 : 1);
//                               });
//                             },
//                             icon: Icon(
//                               _controller.value.volume > 0
//                                   ? Icons.volume_up
//                                   : Icons.volume_off,
//                               color: Colors.white,
//                             ),
//                           ),
//
//                           const Spacer(),
//
//                           // ❌ Back button
//                           IconButton(
//                             onPressed: () => Navigator.pop(context),
//                             icon: const Icon(Icons.close,
//                                 color: Colors.white),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       )
//           : const Center(child: CircularProgressIndicator()),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoScreen extends StatefulWidget {
  final String videoUrl;
  final String? title;

  const VideoScreen({
    super.key,
    required this.videoUrl,
    this.title,
  });

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _controller;
  bool _showControls = true;
  bool _isFullscreen = false;
  Timer? _hideControlsTimer;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _startHideControlsTimer();
      })
      ..setLooping(false); // Change to true if you want looping

    _controller.addListener(_videoListener);
  }

  void _videoListener() {
    if (_controller.value.isInitialized) {
      setState(() {}); // Update UI when playing/paused/seeking
    }
  }

  void _startHideControlsTimer() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _showControls = false);
      }
    });
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);
    if (_showControls) _startHideControlsTimer();
  }

  void _seekForward() {
    final duration = _controller.value.duration;
    final position = _controller.value.position;
    final newPosition = position + const Duration(seconds: 10);
    _controller.seekTo(newPosition < duration ? newPosition : duration);
    _startHideControlsTimer();
  }

  void _seekBackward() {
    final position = _controller.value.position;
    final newPosition = position - const Duration(seconds: 10);
    _controller.seekTo(newPosition > Duration.zero ? newPosition : Duration.zero);
    _startHideControlsTimer();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return duration.inHours > 0 ? "$hours:$minutes:$seconds" : "$minutes:$seconds";
  }

  @override
  void dispose() {
    _hideControlsTimer?.cancel();
    _controller.removeListener(_videoListener);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _controller.value.isInitialized
          ? GestureDetector(
        onTap: _toggleControls,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Video Player
            Center(
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            ),

            // Top Gradient + Title & Back Button
            if (_showControls)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black87, Colors.transparent],
                    ),
                  ),
                  padding: const EdgeInsets.only(
                      left: 16, right: 16, top: 50, bottom: 20),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      if (widget.title != null)
                        Expanded(
                          child: Text(
                            widget.title!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
              ),

            // Center Play/Pause + Skip Buttons
            if (_showControls)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    iconSize: 50,
                    icon: const Icon(Icons.replay_10, color: Colors.white),
                    onPressed: _seekBackward,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _controller.value.isPlaying
                            ? _controller.pause()
                            : _controller.play();
                      });
                      _startHideControlsTimer();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _controller.value.isPlaying
                            ? Icons.pause
                            : Icons.play_arrow,
                        size: 70,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    iconSize: 50,
                    icon: const Icon(Icons.forward_10, color: Colors.white),
                    onPressed: _seekForward,
                  ),
                ],
              ),

            // Bottom Controls
            if (_showControls)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black87],
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Progress Bar
                      VideoProgressIndicator(
                        _controller,
                        allowScrubbing: true,
                        padding: const EdgeInsets.only(bottom: 8),
                        colors: const VideoProgressColors(
                          playedColor: Colors.red,
                          bufferedColor: Colors.white24,
                          backgroundColor: Colors.grey,
                        ),
                      ),

                      // Time + Volume + Fullscreen
                      Row(
                        children: [
                          Text(
                            _formatDuration(_controller.value.position),
                            style: const TextStyle(color: Colors.white),
                          ),
                          const Text(" / ", style: TextStyle(color: Colors.white70)),
                          Text(
                            _formatDuration(_controller.value.duration),
                            style: const TextStyle(color: Colors.white70),
                          ),

                          const Spacer(),

                          // Volume
                          IconButton(
                            icon: Icon(
                              _controller.value.volume > 0
                                  ? Icons.volume_up
                                  : Icons.volume_off,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              _controller.setVolume(
                                  _controller.value.volume > 0 ? 0 : 1);
                            },
                          ),

                          // Fullscreen Toggle
                          IconButton(
                            icon: Icon(
                              _isFullscreen
                                  ? Icons.fullscreen_exit
                                  : Icons.fullscreen,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              setState(() => _isFullscreen = !_isFullscreen);
                              // You can use auto_orientation or native fullscreen here
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      )
          : const Center(
        child: CircularProgressIndicator(color: Colors.red),
      ),
    );
  }
}