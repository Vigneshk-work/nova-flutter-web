// import 'dart:async';

// import 'package:animate_do/animate_do.dart';
// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
// import 'package:percent_indicator/circular_percent_indicator.dart';

// class StreaksIntro extends StatefulWidget {
//   const StreaksIntro({super.key});

//   @override
//   State<StreaksIntro> createState() => _StreaksIntroState();
// }

// class _StreaksIntroState extends State<StreaksIntro>  with SingleTickerProviderStateMixin{
//   bool isTargetsEnabled = false;
//   bool introShownOnceOnResume = false;
//   bool showMainContent = true;
//   bool animateLottieToCenter = false;
//   bool showProgressSection = false;
//   double lottieSize = 150;
//   double lottiePosition = 0;
//   bool showKeepGoingText = false;
//   bool _isVisible = true;
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     startIntroAnimation();
//     // _controller = AnimationController(vsync: this, duration: Duration(seconds: 1));
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   if (!introShownOnceOnResume) {
//     //     introShownOnceOnResume = true;
//     //     startIntroAnimation();
//     //   }
//     // });
//     Timer(const Duration(seconds: 10), () {
//       setState(() {
//         _isVisible = false;
//       });
//     });
//   }


//   void startIntroAnimation() async {
//     await Future.delayed(const Duration(seconds: 2));
//     setState(() {
//       showMainContent = false;
//       lottieSize = 400;
//       lottiePosition = 25;
//     });
//     //await Future.delayed(const Duration(milliseconds: 800));
//     setState(() => showKeepGoingText = true);
//     await Future.delayed(const Duration(seconds: 2));
//     setState(() => showKeepGoingText = false);
//     //await Future.delayed(const Duration(milliseconds: 800));
//     setState(() => showProgressSection = true);
//   }

//   // void startIntroAnimation() async {
//   //   await Future.delayed(Duration(seconds: 2));
//   //   setState(() => showMainContent = false);
//   //   await Future.delayed(Duration(milliseconds: 800));
//   //   setState(() {
//   //     animateLottieToCenter = true;
//   //     lottieSize = 250;
//   //   });
//   //   await Future.delayed(Duration(seconds: 2));
//   //   setState(() => animateLottieToCenter = false);
//   //   await Future.delayed(Duration(milliseconds: 800));
//   //   setState(() => showProgressSection = true);
//   // }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   // void startIntroAnimation() {
//   //   _controller.forward();
//   //   Future.delayed(Duration(seconds: 2), () {
//   //     setState(() {
//   //       isTargetsEnabled = true;
//   //     });
//   //   });
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           if(!showProgressSection) _buildMainContent(),
//           if(showProgressSection) _buildProgressSection()

//           // FadeIn(
//           //   duration: Duration(milliseconds: 800),
//           //   child: Padding(
//           //     padding: EdgeInsets.all(20),
//           //     child: Text(
//           //       "Calendar Heading",
//           //       textAlign: TextAlign.center,
//           //       style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           //     ),
//           //   ),
//           // ),
//           // ZoomIn(
//           //     duration: Duration(milliseconds: 800),
//           //     child: Lottie.asset('assets/animation/calendar_streaks.json', height: 130)),
//           // SizedBox(height: 20),
//           // _buildInfoRow('assets/images/track_goals.png', "Track Goals", "Keep a record of your daily goals"),
//           // _buildInfoRow('assets/images/build_streaks.png', "Build Streaks", "Develop a habit over time"),
//           // _buildInfoRow('assets/images/see_your_progress.png', "See Your Progress", "Track improvements easily"),
//           // _buildProgressSection(),
//         ],
//       ),
//     );
//   }

//   Widget _buildMainContent() {
//     return Column(
//       children: [
//         FadeIn(
//           duration: const Duration(milliseconds: 800),
//           child: const Padding(
//             padding: EdgeInsets.all(8),
//             child: Text(
//               "visualize your journey.\nimprove health over time",
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ),
//         AnimatedContainer(
//           duration: const Duration(milliseconds: 800),
//           curve: Curves.easeInOut,
//           height: lottieSize,
//           //margin: EdgeInsets.only(top: lottiePosition),
//           child: Lottie.asset('assets/animation/calendar_streaks.json'),
//         ),
//         if (!showKeepGoingText)
//           Column(
//             children: [
//               const SizedBox(height: 40),
//               _buildInfoRow('assets/images/track_goals.png', "track goals", "easily track your progress, this helps motivates you to keep working on achieve your goals"),
//               _buildInfoRow('assets/images/build_streaks.png', "build streaks", "consistency is key when working to accomplish goals, we help form & maintain healthy habits"),
//               _buildInfoRow('assets/images/see_your_progress.png', "see your progress", "visualise your goals and streaks weekly, monthly and annually"),
//             ],
//           ),
//         if (showKeepGoingText)
//           FadeIn(
//             duration: const Duration(milliseconds: 800),
//             child: const Text(
//               "maintain daily streaks\nand take control over your\nhealth",
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildInfoRow(String iconPath, String title, String description) {
//     return FadeInLeft(
//       duration: const Duration(milliseconds: 800),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//         child: Row(
//           children: [
//             Image.asset(iconPath, width: 35, height: 35),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//                   Text(description, style: const TextStyle(fontSize: 12)),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildProgressSection() {
//     return AnimatedOpacity(
//       duration: const Duration(milliseconds: 800),
//       opacity: _isVisible ? 1.0 : 0.0,
//       child: FadeIn(
//         duration: const Duration(milliseconds: 800),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             SizedBox(height: 20,),
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 CircularPercentIndicator(
//                   radius: 50,
//                   lineWidth: 10,
//                   percent: 1.0,
//                   progressColor: Colors.orange,
//                   animation: true,
//                   animationDuration: 800,
//                 ),
//                 CircularPercentIndicator(
//                   radius: 35,
//                   lineWidth: 8,
//                   percent: 1.0,
//                   progressColor: Colors.green,
//                   animation: true,
//                   animationDuration: 800,
//                 ),
//               ],
//             ),
//             const SizedBox(height: 40),
//             _buildProgressInfo("track activity", "track your daily activity levels, get moving and stay motivated to achieve your fitness goals.", Colors.orange),
//             _buildProgressInfo("track calories", "make healthy food choices, track your calories and learn along the way.", Colors.green),
//             _buildProgressInfo("calories exceed", "get notified when you exceed you calorie goals", Colors.red),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildProgressInfo(String title, String description, Color color) {
//     return AnimatedOpacity(
//       duration: const Duration(milliseconds: 800),
//       opacity: _isVisible ? 1.0 : 0.0,
//       child: FadeInRight(
//         duration: const Duration(milliseconds: 800),
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Row(
//             children: [
//               CircularPercentIndicator(
//                 radius: 30,
//                 lineWidth: 6,
//                 percent: 1.0,
//                 progressColor: color,
//                 animation: true,
//                 animationDuration: 800,
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
//                     Text(description, style: const TextStyle(fontSize: 12)),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildLottieExpanded() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         AnimatedContainer(
//           duration: const Duration(milliseconds: 800),
//           curve: Curves.easeInOut,
//           height: lottieSize,
//           child: Lottie.asset('assets/calendar_streaks.json'),
//         ),
//         const SizedBox(height: 20),
//         FadeIn(
//           duration: const Duration(milliseconds: 800),
//           child: const Text(
//             "Keep Going!",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildLottieCentered() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         ZoomIn(
//           duration: const Duration(milliseconds: 800),
//           child: Lottie.asset('assets/animation/calendar_streaks.json', height: 200),
//         ),
//         const SizedBox(height: 20),
//         FadeIn(
//           duration: const Duration(milliseconds: 800),
//           child: const Text(
//             "Keep Going!",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//         ),
//       ],
//     );
//   }
// }