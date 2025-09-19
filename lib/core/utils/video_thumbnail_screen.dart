// // import 'package:flutter/material.dart';
// // import 'package:novo_app/core/constants/padding_size.dart';
// // import 'package:novo_app/core/themes/app_font_size.dart';
// // import 'package:novo_app/core/utils/gap.dart';
// // import 'package:novo_app/core/utils/video_player_screen.dart';
// //
// // class VideoThumbnailScreen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         backgroundColor: Colors.black,
// //         elevation: 0,
// //         automaticallyImplyLeading: true,
// //         leading: Padding(
// //           padding: const EdgeInsets.only(left: 8.0),
// //           child: IconButton(
// //             icon: const Icon(
// //               Icons.arrow_back_ios,
// //               color: Colors.white,
// //               size: 20,
// //             ),
// //             onPressed: () {
// //               Navigator.pop(context);
// //             },
// //           ),
// //         ),
// //       ),
// //       backgroundColor: Colors.black,
// //       body: Center(
// //         child: Stack(
// //           children: [
// //             Column(
// //               children: [
// //                 SizedBox(
// //                   height: MediaQuery.sizeOf(context).height * 0.7,
// //                   width: double.infinity,
// //                   child: Align(
// //                     alignment: Alignment.center,
// //                     child: Center(
// //                       child: Image.asset(
// //                         'assets/images/video_thumbnail.jpg',
// //                         fit: BoxFit.cover,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             Positioned(
// //               bottom: 0,
// //               child: Container(
// //                 padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
// //                 width: MediaQuery.sizeOf(context).width,
// //                 child: Row(
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     SizedBox(
// //                       width: MediaQuery.sizeOf(context).width * 0.65,
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             'Watch',
// //                             style: Theme.of(context)
// //                                 .textTheme
// //                                 .headlineSmall!
// //                                 .copyWith(
// //                                   fontWeight: FontWeight.bold,
// //                                   color: Colors.white,
// //                                 ),
// //                           ),
// //                           Row(
// //                             children: [
// //                               Icon(
// //                                 Icons.play_arrow,
// //                                 color: Colors.white,
// //                                 size: 20,
// //                               ),
// //                               const Gap(W: AppPaddingSize.p4),
// //                               Text(
// //                                 '2 m',
// //                                 style: Theme.of(context)
// //                                     .textTheme
// //                                     .headlineSmall!
// //                                     .copyWith(
// //                                       fontSize: AppFontSize.s12,
// //                                       color: Colors.white,
// //                                     ),
// //                               ),
// //                             ],
// //                           ),
// //                           const Gap(H: AppPaddingSize.p10),
// //                           Text(
// //                             'Carbs & Its Impact on Your Blood Glucose',
// //                             maxLines: 2,
// //                             overflow: TextOverflow.ellipsis,
// //                             softWrap: true,
// //                             style: Theme.of(context)
// //                                 .textTheme
// //                                 .headlineSmall!
// //                                 .copyWith(
// //                                   fontSize: AppFontSize.s14,
// //                                   color: Colors.grey,
// //                                 ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     const Gap(W: AppPaddingSize.p10),
// //                     ElevatedButton(
// //                       onPressed: () {
// //                         Navigator.push(
// //                             context,
// //                             MaterialPageRoute(
// //                                 builder: (context) => VideoPlayerScreen()));
// //                       },
// //                       child: Icon(
// //                         Icons.play_arrow,
// //                         size: 40,
// //                       ),
// //                       style: ElevatedButton.styleFrom(
// //                         shape: CircleBorder(),
// //                         padding: EdgeInsets.all(16.0),
// //                         backgroundColor: Colors.white,
// //                         foregroundColor: Colors.black,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:novo_app/core/constants/padding_size.dart';
// import 'package:novo_app/core/themes/app_font_size.dart';
// import 'package:novo_app/core/utils/gap.dart';
// import 'package:novo_app/core/utils/video_player_screen.dart';
// import 'package:novo_app/features/home/domain/entities/module_data_entity.dart';

// import '../constants/api_constants.dart';

// class VideoThumbnailScreen extends StatelessWidget {
//   final String? videoUrl;
//   final String? thumbnailPath;
//   final ModuleDataEntity moduleData;

//   static const String baseImageUrl =
//       '${ApiConstants.baseImageUrl}/';

//   const VideoThumbnailScreen({
//     Key? key,
//     required this.moduleData,
//     this.videoUrl,
//     this.thumbnailPath,
//   }) : super(key: key);

//   String? _getMediaPath() {
//     if (moduleData.lessons.isNotEmpty &&
//         moduleData.lessons.first.media.isNotEmpty) {
//       final mediaItem = moduleData.lessons.first.media.first;
//       final mediaPath = mediaItem.path;
//       return mediaPath;
//     }
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         elevation: 0,
//         automaticallyImplyLeading: true,
//         leading: Padding(
//           padding: const EdgeInsets.only(left: 8.0),
//           child: IconButton(
//             icon: const Icon(
//               Icons.arrow_back_ios,
//               color: Colors.white,
//               size: 20,
//             ),
//             onPressed: () {
//               Navigator.pop(context);
//             },
//           ),
//         ),
//       ),
//       backgroundColor: Colors.black,
//       body: Center(
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 SizedBox(
//                   height: MediaQuery.sizeOf(context).height * 0.7,
//                   width: double.infinity,
//                   child: Align(
//                     alignment: Alignment.center,
//                     child: Center(
//                       child: thumbnailPath != null
//                           ? Image.network(
//                               baseImageUrl + thumbnailPath!,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Image.asset(
//                                   'assets/images/video_thumbnail.jpg',
//                                   fit: BoxFit.cover,
//                                 );
//                               },
//                             )
//                           : Image.asset(
//                               'assets/images/video_thumbnail.jpg',
//                               fit: BoxFit.cover,
//                             ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             Positioned(
//               bottom: 0,
//               child: Container(
//                 padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
//                 width: MediaQuery.sizeOf(context).width,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     SizedBox(
//                       width: MediaQuery.sizeOf(context).width * 0.65,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Watch',
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .headlineSmall!
//                                 .copyWith(
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.white,
//                                 ),
//                           ),
//                           // Row(
//                           //   children: [
//                           //     const Icon(
//                           //       Icons.play_arrow,
//                           //       color: Colors.white,
//                           //       size: 20,
//                           //     ),
//                           //     const Gap(W: AppPaddingSize.p4),
//                           //   ],
//                           // ),
//                           const Gap(H: AppPaddingSize.p10),
//                           Text(
//                             moduleData.lessons.first.title,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             softWrap: true,
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .headlineSmall!
//                                 .copyWith(
//                                   fontSize: AppFontSize.s14,
//                                   color: Colors.grey,
//                                 ),
//                           ),
//                           Text(
//                             moduleData.lessons.first.timeToFinish.toString() +
//                                 ' seconds',
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             softWrap: true,
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .headlineSmall!
//                                 .copyWith(
//                                   fontSize: AppFontSize.s14,
//                                   color: Colors.grey,
//                                 ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const Gap(W: AppPaddingSize.p10),
//                     ElevatedButton(
//                       onPressed: () {
//                         final mediaPath = _getMediaPath();
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => VideoPlayerScreen(
//                               videoUrl: mediaPath != null
//                                   ? baseImageUrl + mediaPath
//                                   : null,
//                             ),
//                           ),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         shape: const CircleBorder(),
//                         padding: const EdgeInsets.all(16.0),
//                         backgroundColor: Colors.white,
//                         foregroundColor: Colors.black,
//                       ),
//                       child: const Icon(
//                         Icons.play_arrow,
//                         size: 40,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
