// import 'package:flutter/material.dart';
// import 'package:novo_app/core/utils/main_screen.dart';
// import 'package:video_player/video_player.dart';

// class VideoSplashScreen extends StatefulWidget {
//   const VideoSplashScreen({super.key});

//   @override
//   State<VideoSplashScreen> createState() => _VideoSplashScreenState();
// }

// class _VideoSplashScreenState extends State<VideoSplashScreen> {
//   late VideoPlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.asset('assets/videos/splash_screen.mp4')
//       ..initialize().then((_) {
//         setState(() {});
//         _controller.play();
//         _controller.setLooping(false);
//       });

//     _controller.addListener(() {
//       if (_controller.value.position == _controller.value.duration) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const MainScreen()),
//         );
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final Size screenSize = MediaQuery.of(context).size;

//     return SafeArea(
//       child: Scaffold(
//         body: Center(
//           child: _controller.value.isInitialized
//               ? SizedBox(
//                   width: screenSize.width,
//                   height: screenSize.height,
//                   child: VideoPlayer(_controller),
//                 )
//               : const CircularProgressIndicator(),
//         ),
//       ),
//     );
//   }
// }
