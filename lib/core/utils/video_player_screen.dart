// // import 'package:flutter/material.dart';
// // import 'package:video_player/video_player.dart';
// // import 'package:chewie/chewie.dart';
// //
// // class VideoPlayerScreen extends StatefulWidget {
// //   @override
// //   _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
// // }
// //
// // class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
// //   late VideoPlayerController _videoPlayerController;
// //   late ChewieController _chewieController;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _videoPlayerController =
// //         VideoPlayerController.asset('assets/videos/diabetes.mp4');
// //     _videoPlayerController.initialize().then((_) {
// //       setState(() {});
// //       _videoPlayerController.setLooping(true);
// //       _videoPlayerController.play();
// //     });
// //
// //     _chewieController = ChewieController(
// //       videoPlayerController: _videoPlayerController,
// //       aspectRatio: _videoPlayerController.value.aspectRatio,
// //       autoPlay: true,
// //       looping: true,
// //       showControls: true,
// //       allowMuting: true,
// //       fullScreenByDefault: false,
// //       allowedScreenSleep: true,
// //       errorBuilder: (context, errorMessage) {
// //         return Center(child: Text(errorMessage));
// //       },
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     _videoPlayerController.dispose();
// //     _chewieController.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return PopScope(
// //       onPopInvokedWithResult: (didPop, result) {
// //         if (didPop) {
// //           _chewieController.pause();
// //           _videoPlayerController.pause();
// //         }
// //       },
// //       child: Scaffold(
// //         body: Center(
// //           child: _videoPlayerController.value.isInitialized
// //               ? Chewie(controller: _chewieController)
// //               : CircularProgressIndicator(),
// //         ),
// //       ),
// //     );
// //   }
// // }
// // import 'package:chewie/chewie.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'package:video_player/video_player.dart';
// //
// // class VideoPlayerScreen extends StatefulWidget {
// //   final String? videoUrl;
// //   const VideoPlayerScreen({
// //     Key? key,
// //     required this.videoUrl,
// //   }) : super(key: key);
// //
// //   @override
// //   _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
// // }
// //
// // class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
// //   late VideoPlayerController _videoPlayerController;
// //   ChewieController? _chewieController;
// //   bool _isInitialized = false;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     // Force landscape orientation when screen initializes
// //     SystemChrome.setPreferredOrientations([
// //       DeviceOrientation.landscapeLeft,
// //       DeviceOrientation.landscapeRight,
// //     ]);
// //     _initializeVideo();
// //   }
// //
// //   void _initializeVideo() async {
// //     if (widget.videoUrl != null) {
// //       _videoPlayerController = VideoPlayerController.networkUrl(
// //         Uri.parse(widget.videoUrl!),
// //       );
// //
// //       try {
// //         await _videoPlayerController.initialize();
// //         _chewieController = ChewieController(
// //           videoPlayerController: _videoPlayerController,
// //           aspectRatio: _videoPlayerController.value.aspectRatio,
// //           autoPlay: true,
// //           looping: true,
// //           showControls: true,
// //           allowMuting: true,
// //           // fullScreenByDefault: true,
// //           deviceOrientationsAfterFullScreen: [
// //             DeviceOrientation.landscapeLeft,
// //             DeviceOrientation.landscapeRight,
// //           ],
// //           deviceOrientationsOnEnterFullScreen: [
// //             DeviceOrientation.landscapeLeft,
// //             DeviceOrientation.landscapeRight,
// //           ],
// //           allowedScreenSleep: false,
// //           errorBuilder: (context, errorMessage) {
// //             return Center(
// //               child: Text(
// //                 errorMessage,
// //                 style: const TextStyle(color: Colors.white),
// //               ),
// //             );
// //           },
// //         );
// //         setState(() {
// //           _isInitialized = true;
// //           // WidgetsBinding.instance.addPostFrameCallback((_) {
// //           //   _chewieController!.enterFullScreen();
// //           // });
// //         });
// //       } catch (error) {
// //         setState(() {
// //           _isInitialized = false;
// //         });
// //       }
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     // Reset orientation when disposing
// //     SystemChrome.setPreferredOrientations([
// //       DeviceOrientation.portraitUp,
// //       DeviceOrientation.portraitDown,
// //       DeviceOrientation.landscapeLeft,
// //       DeviceOrientation.landscapeRight,
// //     ]);
// //     _videoPlayerController.dispose();
// //     _chewieController?.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return PopScope(
// //       onPopInvokedWithResult: (didPop, result) async {
// //         if (didPop) {
// //           _chewieController?.pause();
// //           _videoPlayerController.pause();
// //           // Reset orientation when popping
// //           await SystemChrome.setPreferredOrientations([
// //             DeviceOrientation.portraitUp,
// //             DeviceOrientation.portraitDown,
// //             DeviceOrientation.landscapeLeft,
// //             DeviceOrientation.landscapeRight,
// //           ]);
// //         }
// //       },
// //       child: Scaffold(
// //         backgroundColor: Colors.black,
// //         appBar: AppBar(
// //           backgroundColor: Colors.black,
// //           elevation: 0,
// //           leading: IconButton(
// //             icon: const Icon(Icons.arrow_back, color: Colors.white),
// //             onPressed: () => Navigator.pop(context),
// //           ),
// //         ),
// //         body: Center(
// //           child: widget.videoUrl == null
// //               ? const Text(
// //                   'No video URL provided',
// //                   style: TextStyle(color: Colors.white),
// //                 )
// //               : !_isInitialized
// //                   ? const CircularProgressIndicator(color: Colors.white)
// //                   : Chewie(controller: _chewieController!),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:novo_app/core/utils/CleverTap.dart';
// import 'package:video_player/video_player.dart';

// class VideoPlayerScreen extends StatefulWidget {
//   final String? videoUrl;
//   const VideoPlayerScreen({
//     Key? key,
//     required this.videoUrl,
//   }) : super(key: key);

//   @override
//   _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
// }

// // class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
// //   late VideoPlayerController _videoPlayerController;
// //   ChewieController? _chewieController;
// //   bool _isInitialized = false;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     SystemChrome.setPreferredOrientations([
// //       DeviceOrientation.landscapeLeft,
// //       DeviceOrientation.landscapeRight,
// //     ]);
// //     _initializeVideo();
// //   }
// //
// //   void _initializeVideo() async {
// //     if (widget.videoUrl != null) {
// //       _videoPlayerController = VideoPlayerController.networkUrl(
// //         Uri.parse(widget.videoUrl!),
// //       );
// //
// //       try {
// //         await _videoPlayerController.initialize();
// //         _chewieController = ChewieController(
// //           videoPlayerController: _videoPlayerController,
// //           aspectRatio: _videoPlayerController.value.aspectRatio,
// //           autoPlay: true,
// //           looping: true,
// //           showControls: true,
// //           allowMuting: true,
// //           customControls: _CustomControls(onBackPressed: () {
// //             Navigator.pop(context);
// //             // Navigator.pop(context);
// //           }),
// //           deviceOrientationsAfterFullScreen: [
// //             DeviceOrientation.landscapeLeft,
// //             DeviceOrientation.landscapeRight,
// //           ],
// //           deviceOrientationsOnEnterFullScreen: [
// //             DeviceOrientation.landscapeLeft,
// //             DeviceOrientation.landscapeRight,
// //           ],
// //           allowedScreenSleep: false,
// //           errorBuilder: (context, errorMessage) {
// //             return Center(
// //               child: Text(
// //                 errorMessage,
// //                 style: const TextStyle(color: Colors.white),
// //               ),
// //             );
// //           },
// //         );
// //         setState(() {
// //           _isInitialized = true;
// //         });
// //       } catch (error) {
// //         setState(() {
// //           _isInitialized = false;
// //         });
// //       }
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     SystemChrome.setPreferredOrientations([
// //       DeviceOrientation.portraitUp,
// //       DeviceOrientation.portraitDown,
// //       DeviceOrientation.landscapeLeft,
// //       DeviceOrientation.landscapeRight,
// //     ]);
// //     _videoPlayerController.dispose();
// //     _chewieController?.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return PopScope(
// //       onPopInvokedWithResult: (didPop, result) async {
// //         if (didPop) {
// //           _chewieController?.pause();
// //           _videoPlayerController.pause();
// //           await SystemChrome.setPreferredOrientations([
// //             DeviceOrientation.portraitUp,
// //             DeviceOrientation.portraitDown,
// //             DeviceOrientation.landscapeLeft,
// //             DeviceOrientation.landscapeRight,
// //           ]);
// //         }
// //       },
// //       child: Scaffold(
// //         backgroundColor: Colors.black,
// //         body: Center(
// //           child: widget.videoUrl == null
// //               ? const Text(
// //                   'No video URL provided',
// //                   style: TextStyle(color: Colors.white),
// //                 )
// //               : !_isInitialized
// //                   ? const CircularProgressIndicator(color: Colors.white)
// //                   : Chewie(controller: _chewieController!),
// //         ),
// //       ),
// //     );
// //   }
// // }
// class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
//   late VideoPlayerController _videoPlayerController;
//   ChewieController? _chewieController;
//   bool _isInitialized = false;

//   @override
//   void initState() {
//     super.initState();
//     // Allow landscape orientations when video starts
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.landscapeLeft,
//       DeviceOrientation.landscapeRight,
//     ]);
//     _initializeVideo();
//   }

//   @override
//   void dispose() {
//     // Revert to portrait-only orientation when exiting video
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]);
//     _videoPlayerController.dispose();
//     _chewieController?.dispose();
//     super.dispose();
//   }

//   void _initializeVideo() async {
//     CleverTapAnalytic.trackEvent("VIDEO_PLAYED",{});
//     if (widget.videoUrl != null) {
//       _videoPlayerController = VideoPlayerController.networkUrl(
//         Uri.parse(widget.videoUrl!),
//       );

//       try {
//         await _videoPlayerController.initialize();
//         _chewieController = ChewieController(
//           videoPlayerController: _videoPlayerController,
//           aspectRatio: _videoPlayerController.value.aspectRatio,
//           autoPlay: true,
//           looping: true,
//           showControls: true,
//           allowMuting: true,
//           customControls: _CustomControls(onBackPressed: () {
//             Navigator.pop(context);
//           }),
//           deviceOrientationsAfterFullScreen: [
//             DeviceOrientation.landscapeLeft,
//             DeviceOrientation.landscapeRight,
//           ],
//           deviceOrientationsOnEnterFullScreen: [
//             DeviceOrientation.landscapeLeft,
//             DeviceOrientation.landscapeRight,
//           ],
//           allowedScreenSleep: false,
//           errorBuilder: (context, errorMessage) {
//             return Center(
//               child: Text(
//                 errorMessage,
//                 style: const TextStyle(color: Colors.white),
//               ),
//             );
//           },
//         );
//         setState(() {
//           _isInitialized = true;
//         });
//       } catch (error) {
//         setState(() {
//           _isInitialized = false;
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(
//         child: widget.videoUrl == null
//             ? const Text(
//                 'No video URL provided',
//                 style: TextStyle(color: Colors.white),
//               )
//             : !_isInitialized
//                 ? const CircularProgressIndicator(color: Colors.white)
//                 : Chewie(controller: _chewieController!),
//       ),
//     );
//   }
// }

// class _CustomControls extends StatefulWidget {
//   final VoidCallback onBackPressed;

//   const _CustomControls({required this.onBackPressed});

//   @override
//   State<_CustomControls> createState() => _CustomControlsState();
// }

// class _CustomControlsState extends State<_CustomControls> {
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         const MaterialControls(), // Default Chewie controls
//         Positioned(
//           top: 16,
//           left: 16,
//           child: SafeArea(
//             child: IconButton(
//               icon: const Icon(Icons.arrow_back, color: Colors.white),
//               onPressed: widget.onBackPressed,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
