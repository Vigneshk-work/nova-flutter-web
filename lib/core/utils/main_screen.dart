// import 'dart:async';
// import 'dart:convert';
// import 'dart:developer';
// import 'dart:io';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:just_audio_background/just_audio_background.dart';
// import 'package:novo_app/core/cubit/cubit/update_profile_pic_cubit.dart';
// import 'package:novo_app/core/networks/dio.dart';
// import 'package:novo_app/core/utils/CleverTap.dart';
// import 'package:novo_app/core/utils/fetch_image_url.dart';
// import 'package:novo_app/core/utils/gap.dart';
// import 'package:novo_app/core/utils/video_player_screen.dart';
// import 'package:novo_app/features/chatbot/presentation/screens/chat_box.dart';
// import 'package:novo_app/features/dia_world/presentation/screens/dia_world_tab_screen.dart';
// import 'package:novo_app/features/home/presentation/bloc/home_bloc.dart';
// import 'package:novo_app/features/home/presentation/screens/home_screen.dart';
// import 'package:novo_app/features/profile/presentation/screens/general_profile_screen.dart';
// import 'package:novo_app/features/rybelsus_corner_home/presentation/screen/prescription_rejection_screen.dart';
// import 'package:novo_app/features/rybelsus_corner_home/presentation/screen/prescription_success_screen.dart';
// import 'package:novo_app/features/rybelsus_corner_home/presentation/screen/prescription_upload_screen.dart';
// import 'package:novo_app/features/tad_talks/domain/entities/tad_talk_entity.dart';
// import 'package:novo_app/features/tad_talks/presentation/screens/tad_talks_tab_screen.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../features/auth/domain/entities/user_save_details.dart';
// import '../../features/di_arts/domain/entities/magazine_entity.dart';
// import '../../features/di_arts/presentation/screens/di_arts_tab_view.dart';
// import '../../features/di_arts/presentation/screens/ind_article_screen.dart';
// import '../../features/home/presentation/widgets/audio_module.dart';
// import '../../features/novo_run/presentation/screens/novo_run_tab.dart';
// import '../../features/rybelsus_corner_home/presentation/screen/rybelsus_bottom_navigation.dart';
// import '../../injection_container.dart';
// import '../constants/api_constants.dart';
// import '../constants/prefs.dart';
// import '../themes/theme_bloc.dart';
// import '../themes/themes.dart';

// class MainScreen extends StatefulWidget {
//   const MainScreen({Key? key}) : super(key: key);

//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int _selectedIndex = 0;
//   TadTalkEntity? tadTalk;
//   List<TadTalkEntity> diaWorld = [];
//   String? _patientId;
//   late List<String> healthGoals = [];
//   late String conditions='';
//   String _cachedProfileImageUrl = "";
//   bool _isProfileImageLoading = true;



//   // HomeEntity? diaWorldDAta;
//   bool? isPrescriptionApproved;
//   List<MagazineEntity> _magazines = [];
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();
//   bool _isLoading = true;

//   //used in getRebelsusStatusScreen to prevent prescription upload screen to get pushed multiple times, in case, presciption status is not accepted or true
//   static bool PrescriptionUploadScreenNavigated = false;

//   String? _currentlyPlayingAudioTitle;
//   bool _isAudioPlaying = false;
//   Duration? _totalDuration;
//   Duration? _currentPosition;
//   final dioClient = sl<DioClient>();

//   final TextEditingController _searchController = TextEditingController();
//   List<Map<String, dynamic>> _searchResults = [];
//   // late final List<Widget> _screens;
//   Map<String, dynamic>? patientData;
//   late int? campaignId;
//   String _profileImage = "";

//   bool? isPrescriptionRejected;
//   bool? isPrescriptionPending;

//   Timer? _debounce;

//   String prescriptionEndDate = '';
//   final audioModule = AudioModule.instance;

//   @override
//   void initState() {
//     super.initState();
//     fetchPatientData().then((_) {
//     // After patient data is loaded, fetch the cached profile image
//     fetchProfileImage();
//     });


//     getRebelsusStatusScreen(); //it will check if we were on rebelsus earlier and will directly take us there if we were

//     _initializeNotifications();
    
//   }

//   late final List<Widget> _screens = [
//     HomeScreen(
//       onDataFetched: _onDataFetched,
//     ),
//     TadTalksTabScreen(data: tadTalk),
//     DiaWorldTabScreen(data: diaWorld),
//     DiArtsTabView(
//       onMagazinesFetched: handleMagazinesFetched,
//     ),
//     const NovoRunTabScreen(),
//   ];




//   Future<void> getRebelsusStatusScreen() async {
//     SharedPreferencesService sharedPreferencesService =
//         SharedPreferencesService();
//     final res = await sharedPreferencesService.getRebelsusStatus();
//     log('Rebelsus screen was accessed when app was closed: $res');
//     if (res) {
//       try {
//         SharedPreferencesService sharedPreferencesService =
//             SharedPreferencesService();
//         UserSaveDetails? userDetails =
//             await sharedPreferencesService.loadUserStart();
//         final token = await sharedPreferencesService.getAccessToken();
//         _patientId = userDetails?.patientId.toString();

//         if (_patientId == null || _patientId!.isEmpty) return;

//         final response = await dioClient.dio.get(
//           '${ApiConstants.baseUrl}/prescription/get/$_patientId',
//           options: Options(
//             headers: {
//               'Content-Type': 'application/json',
//             },
//             validateStatus: (status) => status! < 500,
//           ),
//         );
//         if (response.statusCode == 200 && mounted) {
//           if (response.data['data'] != null &&
//               response.data['data'].isNotEmpty) {
//             List<dynamic> sortedData = List.from(response.data['data'])
//               ..sort((a, b) => DateTime.parse(b['created_at'])
//                   .compareTo(DateTime.parse(a['created_at'])));
//             final now = DateTime.now();
//             final approvedPrescription = sortedData.firstWhere(
//               (item) {
//                 if (item['status'] != 'approved') return false;

//                 final startDate = DateTime.parse(item['test_date']);
//                 final endDate = DateTime(startDate.year, startDate.month + 6,
//                     startDate.day - 1); // 6 months later

//                 return startDate.isBefore(now) && endDate.isAfter(now);
//               },
//               orElse: () => {},
//             );
//             // await sharedPreferencesService.saveMedicationStartDate(approvedPrescription['test_date']);
//             final approvedPrescriptionIndex = sortedData.indexWhere(
//               (item) {
//                 if (item['status'] == 'rejected') return false;

//                 final startDate = DateTime.parse(item['test_date']);
//                 final endDate = DateTime(startDate.year, startDate.month + 6,
//                     startDate.day - 1); // 6 months later

//                 return startDate.isBefore(now) && endDate.isAfter(now);
//               },
//             );
//             if (sortedData.length == 1 &&
//                 sortedData[0]["status"] == 'rejected') {
//               await sharedPreferencesService.setRebelsusStatus(false); //as previosly user was on rebelsus, but now as prescription status is not true we will set rebelsus status to false

//               PrescriptionUploadScreenNavigated = true;
//               Navigator.of(context).push(MaterialPageRoute(
//                   builder: (context) => const PrescriptionRejectionScreen()));
//             }
//             final medicationStartDate = sortedData[0]['test_date'];
//             // final medicationStartDate = sortedData[approvedPrescriptionIndex]['test_date'];
//             //await SharedPreferencesService().saveMedicationStartDate(medicationStartDate);
//             if (sortedData.isEmpty) {
//               Navigator.of(context).push(MaterialPageRoute(
//                   builder: (context) => RybelsusMainScreen(
//                         profileImage: _cachedProfileImageUrl,
//                       )));
//             } else {
//               final latestPrescription = sortedData[0];
//               // final medicationStartDate = sortedData[approvedPrescriptionIndex]['test_date'];
//               final prevPrescription =
//                   sortedData.length > 1 ? sortedData[1] : {"status": ""};
//               // );
//               final status = latestPrescription['status'];
//               final startDate = DateTime.parse(medicationStartDate);
//               // final endDate = startDate.add(const Duration(days: 6 * 30)); // 6 months later
//               final endDate =
//                   DateTime(startDate.year, startDate.month + 6, startDate.day);
//               final prevStartDate = prevPrescription.containsKey("test_date")
//                   ? DateTime.parse(prevPrescription['test_date'])
//                   : DateTime.now();

//               // final endDate = startDate.add(const Duration(days: 6 * 30)); // 6 months later
//               final prevEndDate = DateTime(prevStartDate.year,
//                   prevStartDate.month + 6, prevStartDate.day);

//               final now = DateTime.now();

//               var withinLast15Days =
//                   now.isAfter(endDate.subtract(const Duration(days: 15))) &&
//                       now.isBefore(endDate);
//               final isCurrentPrescriptionValid =
//                   now.isAfter(startDate) && now.isBefore(endDate);
//               final isPrevPrescriptionValid =
//                   prevPrescription.containsKey("test_date")
//                       ? now.isAfter(prevStartDate) && now.isBefore(prevEndDate)
//                       : false;
//               final hasRenewalRequestAfterEndDate = sortedData.any((entry) {
//                 final createdAt = DateTime.parse(entry['created_at']);
//                 final status = entry['status']; // Get the status of each entry
//                 return createdAt.isAfter(endDate) &&
//                     (status == null || status == "");
//               });

//               if (isCurrentPrescriptionValid && status == 'approved') {
//                 await sharedPreferencesService
//                     .saveMedicationStartDate(latestPrescription['test_date']);
//                 // need to pass withinLast15Days

//                 Navigator.of(context).push(MaterialPageRoute(
//                     builder: (context) => RybelsusMainScreen(
//                         profileImage: _cachedProfileImageUrl,
//                         withinLast15Days: withinLast15Days,
//                         prescriptionStatus: status ?? '',
//                         hasPrevPrescription: false)));
//               }

//               if (!isCurrentPrescriptionValid && status == 'approved') {
//                 if (isPrevPrescriptionValid &&
//                     prevPrescription['status'] == 'approved') {
//                   await sharedPreferencesService
//                       .saveMedicationStartDate(prevPrescription['test_date']);
//                   Navigator.of(context).push(MaterialPageRoute(
//                       builder: (context) => RybelsusMainScreen(
//                           profileImage: _cachedProfileImageUrl,
//                           withinLast15Days: false,
//                           prescriptionStatus: status ?? '',
//                           hasPrevPrescription: false)));
//                 } else {
//                   await sharedPreferencesService.setRebelsusStatus(
//                       false); //as previosly user was on rebelsus, but now as prescription status is not true we will set rebelsus to false
//                   if (PrescriptionUploadScreenNavigated == false) {
//                     PrescriptionUploadScreenNavigated = true;
//                     Navigator.of(context).push(
//                       MaterialPageRoute(
//                         builder: (context) => const PrescriptionUploadScreen(),
//                       ),
//                     );
//                   }
//                 }
//               }
//               if (status == 'rejected') {
//                 var prevSta = prevPrescription['status'];
//                 if (isPrevPrescriptionValid &&
//                     prevPrescription['status'] == 'approved') {
//                   await sharedPreferencesService
//                       .saveMedicationStartDate(prevPrescription['test_date']);
//                   Navigator.of(context).push(MaterialPageRoute(
//                       builder: (context) => RybelsusMainScreen(
//                           profileImage: _cachedProfileImageUrl,
//                           withinLast15Days: true,
//                           prescriptionStatus: status ?? '',
//                           hasPrevPrescription: false)));
//                 } else {
//                   await sharedPreferencesService.setRebelsusStatus(
//                       false); //as previosly user was on rebelsus, but now as prescription status is not true we will set rebelsus to false
//                   if (PrescriptionUploadScreenNavigated ==
//                       false) //if we had already navigated to this screen, it will not navigate again
//                   {
//                     PrescriptionUploadScreenNavigated = true;
//                     Navigator.of(context).push(MaterialPageRoute(
//                         builder: (context) =>
//                             const PrescriptionRejectionScreen()));
//                   }
//                 }
//               }
//               if (status == null) {
//                 SharedPreferences? _prefs =
//                     await SharedPreferences.getInstance();
//                 final userJson = _prefs!.getString('user_start');
//                 String name = "", phone = "";
//                 if (userJson != null) {
//                   final Map<String, dynamic> userMap =
//                       jsonDecode(userJson); // Decode JSON string
//                   name = userMap["name"];
//                   phone = userMap["phone"];
//                 }
//                 if (isPrevPrescriptionValid &&
//                         prevPrescription['status'] == 'approved' ||
//                     phone == "9999449999" ||
//                     phone == "9999559999") {
//                   if (phone != "9999449999" && phone != "9999559999")
//                     await sharedPreferencesService
//                         .saveMedicationStartDate(prevPrescription['test_date']);
//                   Navigator.of(context).push(MaterialPageRoute(
//                       builder: (context) => RybelsusMainScreen(
//                           profileImage: _cachedProfileImageUrl,
//                           withinLast15Days: false,
//                           prescriptionStatus: status ?? '',
//                           hasPrevPrescription: false)));
//                 } else {
//                   Navigator.of(context).push(MaterialPageRoute(
//                       builder: (context) => const PrescriptionSuccessScreen()));
//                 }
//               }
//             }
//           } else {
//             await sharedPreferencesService.setRebelsusStatus(
//                 false); //as previosly user was on rebelsus, but now as prescription status is not true we will set rebelsus to false
//             if (PrescriptionUploadScreenNavigated == false) {
//               PrescriptionUploadScreenNavigated = true;
//               Navigator.of(context).push(MaterialPageRoute(
//                   builder: (context) => const PrescriptionUploadScreen()));
//             }
//           }
//         }
//       } catch (e) {
//       }
//     }
//   }

//  Future<void> fetchPatientData() async {
//   try {
//     SharedPreferencesService sharedPreferencesService = SharedPreferencesService();
//     UserSaveDetails? userDetails = await sharedPreferencesService.loadUserStart();
//     final accessToken = await SharedPreferencesService().getAccessToken();
//     _patientId = userDetails?.patientId.toString();
    
//     final response = await dioClient.dio.get(
//       '${ApiConstants.baseUrl}/patient/$_patientId',
//       options: Options(
//         headers: {
//           'Content-Type': 'application/json',
//         },
//         validateStatus: (status) => status! < 500,
//       ),
//     );

//     if (response.statusCode == 200 ) {
//       setState(() {
//         late int? campaignDataId;
//         campaignDataId = response.data['data']['campaign_data_id'] ?? 0;

//         patientData = response.data['data'];

//         // Save profile image to shared preferences
//         if (patientData?['profile_image'] != null && patientData!['profile_image'].toString().isNotEmpty) {
//           saveProfileImage(patientData?['profile_image'] ?? "");
//           // _cachedProfileImageUrl = patientData?['profile_image'] ?? "";
//         }
        
//         if (userDetails!.name != patientData!['name']) {
//           userDetails.name = patientData!['data']['name'];
//           sharedPreferencesService.saveUserStart(userDetails);
//         }
        
//         healthGoals = List<String>.from(response.data['data']['health_goals']);
//         conditions = response.data['data']['conditions'][0];
        
//         saveHealthGoals(healthGoals);
//         saveHeightAndWeight(patientData!['height']?.toString() ?? "",
//             patientData!['weight']?.toString() ?? "");
            
//         _profileImage = patientData!['profile_image'] ?? "";

//         // Update HomeScreen with new health goals
//         _screens[0] = HomeScreen(
//           onDataFetched: _onDataFetched,
//         );
//         _isLoading = false;
//         // _isProfileImageLoading = false;
//       });
//     } else {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//           // _isProfileImageLoading = false;
//         });
//       }
//     }
//   } catch (e) {
//     if(mounted) {
//       setState(() {
//         _isLoading = false;
//         // _isProfileImageLoading = false;
//       });
//     }
//   }
// }

// Future<void> fetchProfileImage() async {
//   // Only try to fetch from cache if we don't already have the image from API
  
//     try {
//       SharedPreferencesService sharedPreferencesService = SharedPreferencesService();
//       String profileImage = await sharedPreferencesService.getProfileImage();
//       if (profileImage.isNotEmpty) {
//         setState(() {
//           _cachedProfileImageUrl = profileImage;
//           _isProfileImageLoading = false;
//         });
//       }
//     } catch (e) {
//       if(mounted){
//       setState(() {
//         _isProfileImageLoading = false;
//       });}
//     }
  
// }


// // Add this method to save health goals
//   Future<void> saveHealthGoals(List<String> goals) async {
//     try {
//       SharedPreferencesService sharedPreferencesService =
//           SharedPreferencesService();
//       await sharedPreferencesService.saveHealthGoals(goals);
//     } catch (e) {
//     }
//   }

//   // Future<void> saveConditions(String condtions) async {
//   //   try {
//   //     SharedPreferencesService sharedPreferencesService =
//   //         SharedPreferencesService();
//   //     await sharedPreferencesService.saveConditions(condtions);
//   //   } catch (e) {
//   //   }
//   // }

//   Future<void> saveHeightAndWeight(String height, String weight) async {
//     try {
//       SharedPreferencesService sharedPreferencesService =
//           SharedPreferencesService();
//       await sharedPreferencesService.saveHeightAndWeight(height, weight);
//     } catch (e) {
//     }
//   }

//   Future<void> saveProfileImage(String image) async {
//     try {
//       SharedPreferencesService sharedPreferencesService =
//           SharedPreferencesService();
//       await sharedPreferencesService.saveProfileImage(image);
//     } catch (e) {
//     }
//   }

//   void handleMagazinesFetched(List<MagazineEntity> magazines) async {
//     for (var magazine in magazines) {
//       String? thumbnailPath =
//           await FetchImageUrl.fetchMagazineImageUrl(magazine);
//     }
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       setState(() {
//         _magazines = magazines;
//       });
//     });
//   }

//   Future<void> _initializeNotifications() async {
//     try {
//       if (Platform.isAndroid) {
//         final status = await Permission.notification.request();
//       }

//       const AndroidInitializationSettings initializationSettingsAndroid =
//           AndroidInitializationSettings('@mipmap/ic_launcher');

//       const DarwinInitializationSettings initializationSettingsIOS =
//           DarwinInitializationSettings(
//         requestSoundPermission: false,
//         requestBadgePermission: false,
//         requestAlertPermission: false,
//       );

//       final InitializationSettings initializationSettings =
//           const InitializationSettings(
//         android: initializationSettingsAndroid,
//         iOS: initializationSettingsIOS,
//       );

//       await _flutterLocalNotificationsPlugin.initialize(
//         initializationSettings,
//         onDidReceiveNotificationResponse: _handleNotificationResponse,
//       );

//       // Create notification channel
//       final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
//           _flutterLocalNotificationsPlugin
//               .resolvePlatformSpecificImplementation<
//                   AndroidFlutterLocalNotificationsPlugin>();

//       if (androidImplementation != null) {
//         await androidImplementation.createNotificationChannel(
//           const AndroidNotificationChannel(
//             'audio_playback_channel',
//             'Audio Playback',
//             description: 'Channel for audio playback notifications',
//             importance: Importance.low,
//             playSound: false,
//             enableVibration: false,
//           ),
//         );
//       }
//     } catch (e) {
//     }
//   }

//   void _handleNotificationResponse(NotificationResponse response) async {

//     if (response.payload == 'audio_playback') {
//       switch (response.actionId) {
//         case 'play_pause':
//           if (_audioPlayer.playing) {
//             await _audioPlayer.pause();
//           } else {
//             await _audioPlayer.play();
//           }
//           break;
//       }
//     }
//   }

//   void _initializeAudioPlayerListeners() {
//     _audioPlayer.playerStateStream.listen((state) {
//       setState(() {
//         _isAudioPlaying = state.playing;

//         if (state.processingState == ProcessingState.completed) {
//           _currentlyPlayingAudioTitle = null;
//           _isAudioPlaying = false;
//           _currentPosition = null;
//         }
//         _updateAudioNotification();
//       });
//     });

//     _audioPlayer.positionStream.listen((position) {
//       setState(() {
//         _currentPosition = position;
//         _updateAudioNotification();
//       });
//     });

//     _audioPlayer.durationStream.listen((duration) {
//       setState(() {
//         _totalDuration = duration;
//       });
//     });
//   }

//   // void _handleNotificationActions(NotificationResponse response) async {
//   //   switch (response.actionId) {
//   //     case 'play_action':
//   //       await _audioPlayer.play();
//   //       break;
//   //     case 'pause_action':
//   //       await _audioPlayer.pause();
//   //       break;
//   //   }
//   // }
//   void _handleNotificationActions(NotificationResponse response) async {
//     try {
//       switch (response.actionId) {
//         case 'play_action':
//           if (_audioPlayer.playerState.processingState !=
//               ProcessingState.completed) {
//             await _audioPlayer.play();
//           } else if (_currentlyPlayingAudioTitle != null) {
//             // If the audio has completed, replay from the beginning
//             await _audioPlayer.seek(Duration.zero);
//             await _audioPlayer.play();
//           }
//           break;
//         case 'pause_action':
//           await _audioPlayer.pause();
//           break;
//         default:
//       }
//     } catch (e) {
//     }
//   }

//   Future<void> _playAudioFromSearch(
//       Map<String, dynamic> audioItem, String index) async {
//     try {
//       final audioUrl = '${ApiConstants.baseImageUrl}/' + audioItem['path'];
//       final thumbnail =
//           '${ApiConstants.baseImageUrl}/' + audioItem['thumbnail_path'];
//       //audioModule.setUrl(audioUrl);
//       if (_currentlyPlayingAudioTitle == audioItem['title']) {
//         if (_isAudioPlaying) {
//           await audioModule.pause();
//         } else {
//           await audioModule.play();
//         }
//         return;
//       }

//       // Stop current audio and play new audio
//       await audioModule.stop();

//       setState(() {
//         _currentlyPlayingAudioTitle = audioItem['title'];
//       });

//       // await _audioPlayer.setAudioSource(AudioSource.uri(Uri.parse(audioUrl)));
//       // await _audioPlayer.setAudioSource(AudioSource.uri(
//       //   Uri.parse(audioUrl),
//       //   tag: MediaItem(
//       //       // Specify a unique ID for each media item:
//       //       id: index,
//       //       // Metadata to display in the notification:
//       //       album: "Audio Modules",
//       //       title: audioItem['title'],
//       //       artUri: Uri.parse(thumbnail)),
//       // ));
//       // await _audioPlayer.play();
//     } catch (e) {
//       setState(() {
//         _currentlyPlayingAudioTitle = null;
//       });
//     }
//   }

//   Future<void> _updateAudioNotification() async {
//     try {
//       if (_currentlyPlayingAudioTitle == null) return;

//       int progress = 0;
//       String durationText = '';
//       if (_totalDuration != null && _currentPosition != null) {
//         progress = ((_currentPosition!.inMilliseconds /
//                     _totalDuration!.inMilliseconds) *
//                 100)
//             .toInt();

//         // Format duration
//         String formatDuration(Duration duration) {
//           String twoDigits(int n) => n.toString().padLeft(2, '0');
//           final minutes = twoDigits(duration.inMinutes.remainder(60));
//           final seconds = twoDigits(duration.inSeconds.remainder(60));
//           return '$minutes:$seconds';
//         }

//         durationText = '${formatDuration(_currentPosition ?? Duration.zero)} / '
//             '${formatDuration(_totalDuration ?? Duration.zero)}';
//       }

//       final isPlaying = _audioPlayer.playing;

//       // Create notification details
//       final androidPlatformChannelSpecifics = AndroidNotificationDetails(
//         'audio_playback_channel',
//         'Audio Playback',
//         channelDescription: 'Channel for audio playback notifications',
//         importance: Importance.low,
//         priority: Priority.low,
//         ongoing: isPlaying,
//         autoCancel: false,
//         showProgress: true,
//         maxProgress: 100,
//         progress: progress,
//         actions: [
//           AndroidNotificationAction(
//             'play_pause',
//             isPlaying ? 'Pause' : 'Play',
//           ),
//         ],
//       );

//       final platformChannelSpecifics = NotificationDetails(
//         android: androidPlatformChannelSpecifics,
//       );

//       // Show the notification
//       await _flutterLocalNotificationsPlugin.show(
//         1, // Unique notification ID
//         isPlaying ? 'Now Playing' : 'Paused',
//         '$_currentlyPlayingAudioTitle - $durationText',
//         platformChannelSpecifics,
//         payload: 'audio_playback',
//       );
//     } catch (e) {
//     }
//   }

//   Future<void> _cancelAudioNotification() async {
//     if (_isAudioPlaying) {
//       return;
//     }

//     // If audio is not playing, proceed to cancel the notification
//     await _flutterLocalNotificationsPlugin.cancel(0);
//   }

 
//   void _searchModules(String query) async {
//     if (tadTalk == null || query.isEmpty) {
//       setState(() {
//         _searchResults = [];
//       });
//       return;
//     }
//     if (tadTalk == null && diaWorld == null) return;

//     List<Map<String, dynamic>> tempResults = [];

//     // First handle audio/video content
//     void fetchMediaItems(dynamic source) {
//       if (source == null) return;
//       for (var module in source.moduleData) {
//         for (var lesson in module.lessons) {
//           for (var mediaItem in lesson.media) {
//             if (mediaItem.type == 'image') continue;

//             if (mediaItem.title.toLowerCase().contains(query.toLowerCase())) {
//               tempResults.add({
//                 'title': mediaItem.title,
//                 'type': mediaItem.type,
//                 'path': mediaItem.path,
//                 'thumbnail_path': mediaItem.thumbnailPath
//               });
//             }
//           }
//         }
//       }
//     }

//     // Process magazines
//     for (var magazine in _magazines) {
//       if (magazine.title.toLowerCase().contains(query.toLowerCase())) {

//         try {
//           String? thumbnailPath =
//               await FetchImageUrl.fetchMagazineImageUrl(magazine);
//           tempResults.add({
//             'title': magazine.title,
//             'type': 'magazine',
//             'thumbnail_path': thumbnailPath,
//             'magazine_data': magazine
//           });
//         } catch (e) {
//         }
//       }
//     }

//     fetchMediaItems(tadTalk);
//     fetchMediaItems(diaWorld[0]);
//     fetchMediaItems(diaWorld[1]);
//     fetchMediaItems(diaWorld[2]);
//     // fetchMediaItems(diaWorld[3]);
//     // fetchMediaItems(diaWorld[4]);
//     // fetchMediaItems(diaWorld[5]);

//     setState(() {
//       _searchResults = tempResults.take(5).toList();
//     });
//   }

//   void _onSearchTextChanged(String query) {
//     if (_debounce?.isActive ?? false) _debounce!.cancel();
//     _debounce = Timer(const Duration(milliseconds: 300), () {
//       _searchModules(query);
//     });
//   }

//   void _onDataFetched(TadTalkEntity data, List<TadTalkEntity> data1,
//       [List<MagazineEntity>? magazines]) {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       setState(() {
//         tadTalk = data;
//         diaWorld = data1;
//         if (magazines != null) {
//           _magazines = magazines;
//         }
//         _screens[1] = TadTalksTabScreen(data: tadTalk);
//         _screens[2] = DiaWorldTabScreen(data: diaWorld);
//       });
//     });
//   }

//   void _onItemTapped(int index) {
//     setState(() {
//       String pagename = (index == 0)
//           ? "Home"
//           : (index == 1)
//               ? "TAD Talks"
//               : (index == 2)
//                   ? "DIA-World"
//                   : (index == 3)
//                       ? "DI-Arts"
//                       : "Novo Run";
//       CleverTapAnalytic.trackEvent("PAGE_NAVIGATED", {"page": pagename});
//       _selectedIndex = index;
//     });
//   }

//   Color _getIconColor(int index) {
//     return _selectedIndex == index
//         ? Theme.of(context).primaryColor
//         : Colors.black;
//   }

//   MagazineEntity _findMagazineByTitle(String title) {
//     return _magazines.firstWhere(
//       (magazine) => magazine.title == title,
//       orElse: () => throw Exception('Magazine not found'),
//     );
//   }

//   @override
//   void dispose() {
//     _audioPlayer.stop();
//     _audioPlayer.dispose();
//     _cancelAudioNotification();
//     _debounce?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_isLoading || _screens == null) {
//       return Scaffold(
//         body: Center(
//           child: CircularProgressIndicator(
//             color: Theme.of(context).primaryColor,
//           ),
//         ),
//       );
//     }

//     return PopScope(
//       canPop: _selectedIndex != 0 || _isSearchExpanded ? false : true,
//       onPopInvoked: (value) async {
//         if (_isSearchExpanded) {
//           setState(() {
//             _isSearchExpanded = false;
//             _searchController.clear();
//             _searchResults.clear();
//           });
//         } else if (_selectedIndex != 0) {
//           SharedPreferencesService sharedPreferences =
//               SharedPreferencesService();
//           log("setRebelsusStatus(false");
//           await sharedPreferences.setRebelsusStatus(false);
//           setState(() {
//             _selectedIndex=0;
//           });
//         }
//         else if(_selectedIndex == 0){
//           exit(0);
//         }
//       },
//       child: BlocBuilder<ThemeBloc, ThemeState>(
//         builder: (context, themeState) {
//           final isDarkMode = themeState.themeData == AppThemes.darkTheme;

//           return Scaffold(
//             appBar: _buildAppBar(isDarkMode),
//             body: _isLoading
//                 ? const Center(
//                     child: CircularProgressIndicator(),
//                   )
//                 // : _error != null
//                 //     ? const Center(
//                 //         child: Text('No Data Available.'),
//                 //       )
//                 : Stack(
//                     children: [
//                       // Main screen content
//                       IndexedStack(
//                         index: _selectedIndex,
//                         children: _screens,
//                       ),
//                       if (_isSearchExpanded)
//                         if (_isSearchExpanded)
//                           Positioned(
//                             top: 0,
//                             left: 0,
//                             right: 0,
//                             child: Container(
//                               color: isDarkMode
//                                   ? AppThemes.primaryColor
//                                   : Colors.white,
//                               child: ListView.builder(
//                                 shrinkWrap: true,
//                                 itemCount: _searchResults.length,
//                                 itemBuilder: (context, index) {
//                                   final result = _searchResults[index];
//                                   return Container(
//                                     margin: const EdgeInsets.symmetric(
//                                         horizontal: 16, vertical: 8),
//                                     child: InkWell(
//                                       onTap: () {
//                                         if (result['type'] == 'video') {
//                                           Navigator.of(context)
//                                               .push(MaterialPageRoute(
//                                             builder: (context) =>
//                                                 VideoPlayerScreen(
//                                               videoUrl:
//                                                   '${ApiConstants.baseImageUrl}/${result['path']}',
//                                             ),
//                                           ));
//                                         } else if (result['type'] == 'audio') {
//                                           _playAudioFromSearch(
//                                               result, index.toString());
//                                         } else if (result['type'] ==
//                                             'magazine') {
//                                           Navigator.of(context)
//                                               .push(MaterialPageRoute(
//                                             builder: (context) =>
//                                                 IndArticleScreen(
//                                               articleData:
//                                                   result['magazine_data'],
//                                             ),
//                                           ));
//                                         }
//                                       },
//                                       child: Row(
//                                         children: [
//                                           // Content Type Icon
//                                           Container(
//                                             width: 40,
//                                             height: 40,
//                                             decoration: BoxDecoration(
//                                               color:
//                                                   Theme.of(context).cardColor,
//                                               borderRadius:
//                                                   BorderRadius.circular(8),
//                                             ),
//                                             child: Icon(
//                                               result['type'] == 'audio'
//                                                   ? Icons.audiotrack
//                                                   : result['type'] == 'video'
//                                                       ? Icons.video_library
//                                                       : Icons.book,
//                                               color: Theme.of(context)
//                                                   .primaryColor,
//                                               size: 24,
//                                             ),
//                                           ),
//                                           const SizedBox(width: 12),

//                                           // Title and Thumbnail Column
//                                           Expanded(
//                                             child: Row(
//                                               children: [
//                                                 // Title
//                                                 Expanded(
//                                                   child: Text(
//                                                     result['title']!,
// // style: TextStyle(
//                                                     //   fontWeight: FontWeight.w500,
//                                                     //   fontSize: 16,
//                                                     // ),
//                                                     style: Theme.of(context)
//                                                         .textTheme
//                                                         .bodySmall
//                                                         ?.copyWith(
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                           fontSize: 16,
//                                                         ),
//                                                     maxLines: 2,
//                                                     overflow:
//                                                         TextOverflow.ellipsis,
//                                                   ),
//                                                 ),
//                                                 const SizedBox(width: 12),

//                                                 // Content Thumbnail
//                                                 Container(
//                                                   width: 60,
//                                                   height: 60,
//                                                   decoration: BoxDecoration(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             8),
//                                                     border: Border.all(
//                                                       color: Colors.grey[300]!,
//                                                       width: 1,
//                                                     ),
//                                                   ),
//                                                   child: ClipRRect(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             8),
//                                                     child:
//                                                         result['thumbnail_path'] !=
//                                                                 null
//                                                             ? Image.network(
//                                                                 '${ApiConstants.baseImageUrl}/${result['thumbnail_path']}',
//                                                                 fit: BoxFit
//                                                                     .cover,
//                                                                 errorBuilder:
//                                                                     (context,
//                                                                         error,
//                                                                         stackTrace) {
//                                                                   return Container(
//                                                                     color: Colors
//                                                                             .grey[
//                                                                         200],
//                                                                     child: Icon(
//                                                                       Icons
//                                                                           .image_not_supported,
//                                                                       color: Colors
//                                                                               .grey[
//                                                                           400],
//                                                                     ),
//                                                                   );
//                                                                 },
//                                                               )
//                                                             : Container(
//                                                                 color: Colors
//                                                                     .grey[200],
//                                                                 child: Icon(
//                                                                   Icons
//                                                                       .image_not_supported,
//                                                                   color: Colors
//                                                                           .grey[
//                                                                       400],
//                                                                 ),
//                                                               ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ),
//                       Positioned(
//                         bottom: 0,
//                         left: 0,
//                         right: 0,
//                         child: Platform.isIOS
//                             ? Container(
//                                 color: Colors.transparent,
//                                 padding:  EdgeInsets.only(
//                                     bottom: MediaQuery.of(context).padding.bottom + 10,
 
//                                     left: 10, right: 10),
//                                 child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 10, horizontal: 10),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(50),
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: Colors.grey.withOpacity(0.3),
//                                           spreadRadius: 5,
//                                           blurRadius: 10,
//                                         ),
//                                       ],
//                                     ),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         for (int i = 0;
//                                             i < _navItems.length;
//                                             i++)
//                                           Expanded(
//                                             child: Padding(
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 4.0),
//                                               child: ElevatedButton(
//                                                   onPressed: () =>
//                                                       _onItemTapped(i),
//                                                   style:
//                                                       ElevatedButton.styleFrom(
//                                                           padding:
//                                                               EdgeInsets.zero,
//                                                           backgroundColor:
//                                                               Colors
//                                                                   .transparent,
//                                                           elevation: 0),
//                                                   child: Column(
//                                                     mainAxisSize: MainAxisSize.min,
//                                                     children: [
                                                      
//                                                       Image.asset(
//                                                         _navItems[i].iconPath,
//                                                         width: 20,
//                                                         height: 20,
//                                                         color: _selectedIndex ==
//                                                                 i
//                                                             ? Theme.of(context)
//                                                                 .primaryColor
//                                                             : Colors.grey,
//                                                       ),
//                                                       const Gap(H: 4),
//                                                       Text(
//                                                         _navItems[i].label,
//                                                         style: _selectedIndex ==
//                                                                 i
//                                                             ? const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w600,
//                                                                 fontSize: 10)
//                                                             : const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w600,
//                                                                 fontSize: 10,
//                                                                 color:
//                                                                     Colors.grey,
//                                                               ),
//                                                       )
//                                                     ],
//                                                   )),
//                                             ),
//                                           )
//                                       ],
//                                     )),
//                               )
//                             : Container(
//                                 color: Colors.transparent,
//                                 padding:  EdgeInsets.only(
//                                     bottom: MediaQuery.of(context).padding.bottom + 15,

//                                     left: 10, right: 10),
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 5, horizontal: 10),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(50),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.grey.withOpacity(0.3),
//                                         spreadRadius: 5,
//                                         blurRadius: 10,
//                                       ),
//                                     ],
//                                   ),
//                                   child: ClipRRect(
//                                     borderRadius: BorderRadius.circular(20),
//                                     child: BottomNavigationBar(
//                                       items: <BottomNavigationBarItem>[
//                                         BottomNavigationBarItem(
//                                           activeIcon: SvgPicture.asset(
//                                             'assets/icons/home_ic.svg',
//                                             colorFilter: ColorFilter.mode(
//                                                 _getIconColor(0),
//                                                 BlendMode.srcIn),
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           icon: Image.asset(
//                                             'assets/icons/home_ic.png',
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           label: 'Home',
//                                         ),
//                                         BottomNavigationBarItem(
//                                             activeIcon: Image.asset(
//                                               'assets/icons/ted_talks_active_ic.png',
//                                               width: 20,
//                                               height: 20,
//                                             ),
//                                             icon: Image.asset(
//                                               'assets/icons/ted_talks_ic.png',
//                                               width: 20,
//                                               height: 20,
//                                             ),
//                                             label: 'TAD Talks'),
//                                         BottomNavigationBarItem(
//                                           activeIcon: Image.asset(
//                                             'assets/icons/dia_world_active_ic.png',
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           icon: Image.asset(
//                                             'assets/icons/dia_world_ic.png',
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           label: 'DIA-World',
//                                         ),
//                                         BottomNavigationBarItem(
//                                           activeIcon: Image.asset(
//                                             'assets/icons/di_arts_active_ic.png',
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           icon: Image.asset(
//                                             'assets/icons/di_arts_ic.png',
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           label: 'DI-Arts',
//                                         ),
//                                         BottomNavigationBarItem(
//                                           activeIcon: Image.asset(
//                                             'assets/icons/novo_run_active_ic.png',
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           icon: Image.asset(
//                                             'assets/icons/novo_run_ic.png',
//                                             width: 20,
//                                             height: 20,
//                                           ),
//                                           label: 'Novo Run',
//                                         ),
//                                       ],
//                                       currentIndex: _selectedIndex,
//                                       selectedIconTheme: IconThemeData(
//                                           color:
//                                               Theme.of(context).primaryColor),
//                                       unselectedIconTheme: const IconThemeData(
//                                           color: Colors.grey),
//                                       onTap: _onItemTapped,
//                                       selectedItemColor:
//                                           const Color(0xFF000080),
//                                       type: BottomNavigationBarType.fixed,
//                                       unselectedItemColor: Colors.black,
//                                       selectedLabelStyle: const TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 10),
//                                       unselectedLabelStyle: const TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 10),
//                                       elevation: 20,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                       ),
//                       Positioned(
//                         bottom: MediaQuery.of(context).padding.bottom + 90,
//                         right: 15,
//                         child: GestureDetector(
//                           onTap: () {
//                             Navigator.of(context).push(
//                               MaterialPageRoute(
//                                 builder: (context) => ChatBox(),
//                               ),
//                             );
//                           },
//                           child: Container(
//                             width: 40.0,
//                             child: ClipOval(
//                               child: Image.asset(
//                                 "assets/icons/chatbot_ic.png",
//                                 fit: BoxFit.fill,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//           );
//         },
//       ),
//     );
//   }

//   bool _isSearchExpanded = false;

//   Future<String> getProfilePic() async {
//     SharedPreferencesService sharedPreferencesService =
//         SharedPreferencesService();
//     String profile = await sharedPreferencesService.getProfileImage();
//     return profile;
//   }

//   PreferredSizeWidget _buildAppBar(bool isDarkMode) {
//     return AppBar(
//       backgroundColor: Theme.of(context).primaryColor,
//       elevation: 0,
//       centerTitle: true,
//       title: AnimatedSize(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//         child: _isSearchExpanded
//             ? Container(
//                 height: 45,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: TextField(
//                   controller: _searchController,
//                   autofocus: true,
//                   style: const TextStyle(color: Colors.black, fontSize: 16),
//                   //onChanged: _searchModules,
//                   onChanged: _onSearchTextChanged,

//                   decoration: InputDecoration(
//                     hintText: 'Search modules...',
//                     hintStyle: TextStyle(color: Colors.grey[600]),
//                     suffixIcon: IconButton(
//                       icon: const Icon(Icons.clear, color: Colors.black),
//                       onPressed: () {
//                         setState(() {
//                           _isSearchExpanded = false;
//                           _searchController.clear();
//                           _searchResults.clear();
//                         });
//                       },
//                     ),
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 10,
//                     ),
//                   ),
//                 ),
//               )
//             : Image.asset(
//                 "assets/images/novoembrace_white.png",
//                 height: 32,
//                 key: const ValueKey('logo'),
//               ),
//       ),
//       leading: Padding(
//         padding: const EdgeInsets.only(left: 16),
//         child: Switch(
//           activeColor: AppThemes.secondaryColor,
//           trackOutlineColor:
//               MaterialStateProperty.all(AppThemes.secondaryColor),
//           thumbColor: MaterialStateProperty.all(AppThemes.secondaryColor),
//           trackColor: MaterialStateProperty.all(AppThemes.primaryColor),
//           value: false,
//           onChanged: (value) async {
//             if (value) {
//               try {
//                 SharedPreferencesService sharedPreferencesService =
//                     SharedPreferencesService();

//                 UserSaveDetails? userDetails =
//                     await sharedPreferencesService.loadUserStart();
//                 final token = await sharedPreferencesService.getAccessToken();
//                 _patientId = userDetails?.patientId.toString();

//                 if (_patientId == null || _patientId!.isEmpty) return;
//                 final response = await dioClient.dio.get(
//                   '${ApiConstants.baseUrl}/prescription/get/$_patientId',
//                   options: Options(
//                     headers: {
//                       'Content-Type': 'application/json',
//                     },
//                     validateStatus: (status) => status! < 500,
//                   ),
//                 );
//                 if (response.statusCode == 200 && mounted) {
//                   if (response.data['data'] != null &&
//                       response.data['data'].isNotEmpty) {
//                     List<dynamic> sortedData = List.from(response.data['data'])
//                       ..sort((a, b) => DateTime.parse(b['created_at'])
//                           .compareTo(DateTime.parse(a['created_at'])));
//                     final now = DateTime.now();
//                     final approvedPrescription = sortedData.firstWhere(
//                       (item) {
//                         if (item['status'] != 'approved') return false;

//                         final startDate = DateTime.parse(item['test_date']);
//                         final endDate = DateTime(
//                             startDate.year,
//                             startDate.month + 6,
//                             startDate.day - 1); // 6 months later

//                         return startDate.isBefore(now) && endDate.isAfter(now);
//                       },
//                       orElse: () => {},
//                     );
//                     final approvedPrescriptionIndex = sortedData.indexWhere(
//                       (item) {
//                         if (item['status'] == 'rejected') return false;

//                         final startDate = DateTime.parse(item['test_date']);
//                         final endDate = DateTime(
//                             startDate.year,
//                             startDate.month + 6,
//                             startDate.day - 1); // 6 months later

//                         return startDate.isBefore(now) && endDate.isAfter(now);
//                       },
//                     );
//                     if (sortedData.length == 1 &&
//                         sortedData[0]["status"] == 'rejected') {
//                       Navigator.of(context).push(MaterialPageRoute(
//                           builder: (context) =>
//                               const PrescriptionRejectionScreen()));
//                     }
//                     final medicationStartDate = sortedData[0]['test_date'];
//                     if (sortedData.isEmpty) {
//                       CleverTapAnalytic.trackEvent("WELLNESS_TO_RYBELSUS_NAVIGATION",{});
//                       Navigator.of(context).push(MaterialPageRoute(
//                           builder: (context) => RybelsusMainScreen(
//                                 profileImage: _cachedProfileImageUrl,
//                               )));
//                     } else {
//                       final latestPrescription = sortedData[0];
//                       // final medicationStartDate = sortedData[approvedPrescriptionIndex]['test_date'];
//                       final prevPrescription = sortedData.length > 1
//                           ? sortedData[1]
//                           : {"status": ""};
//                       final status = latestPrescription['status'];

//                       final startDate = DateTime.parse(medicationStartDate);
//                       final endDate = DateTime(
//                           startDate.year, startDate.month + 6, startDate.day);
//                       final prevStartDate =
//                           prevPrescription.containsKey("test_date")
//                               ? DateTime.parse(prevPrescription['test_date'])
//                               : DateTime.now();

//                       // final endDate = startDate.add(const Duration(days: 6 * 30)); // 6 months later
//                       final prevEndDate = DateTime(prevStartDate.year,
//                           prevStartDate.month + 6, prevStartDate.day);

//                       final now = DateTime.now();

//                       var withinLast15Days = now.isAfter(
//                               endDate.subtract(const Duration(days: 15))) &&
//                           now.isBefore(endDate);

//                       final isCurrentPrescriptionValid =
//                           now.isAfter(startDate) && now.isBefore(endDate);
//                       final isPrevPrescriptionValid =
//                           prevPrescription.containsKey("test_date")
//                               ? now.isAfter(prevStartDate) &&
//                                   now.isBefore(prevEndDate)
//                               : false;

//                       final hasRenewalRequestAfterEndDate =
//                           sortedData.any((entry) {
//                         final createdAt = DateTime.parse(entry['created_at']);
//                         final status =
//                             entry['status']; // Get the status of each entry
//                         return createdAt.isAfter(endDate) &&
//                             (status == null || status == "");
//                       });

//                       if (isCurrentPrescriptionValid && status == 'approved') {
//                         await sharedPreferencesService.saveMedicationStartDate(
//                             latestPrescription['test_date']);
//                         // need to pass withinLast15Days
//                         CleverTapAnalytic.trackEvent("WELLNESS_TO_RYBELSUS_NAVIGATION",{});
//                         Navigator.of(context).push(MaterialPageRoute(
//                             builder: (context) => RybelsusMainScreen(
//                                 profileImage: _cachedProfileImageUrl,
//                                 withinLast15Days: withinLast15Days,
//                                 prescriptionStatus: status ?? '',
//                                 hasPrevPrescription: false)));
//                       }

//                       if (!isCurrentPrescriptionValid && status == 'approved') {
//                         if (isPrevPrescriptionValid &&
//                             prevPrescription['status'] == 'approved') {
//                           await sharedPreferencesService
//                               .saveMedicationStartDate(
//                                   prevPrescription['test_date']);
//                           CleverTapAnalytic.trackEvent("WELLNESS_TO_RYBELSUS_NAVIGATION",{});
//                           Navigator.of(context).push(MaterialPageRoute(
//                               builder: (context) => RybelsusMainScreen(
//                                   profileImage: _cachedProfileImageUrl,
//                                   withinLast15Days: false,
//                                   prescriptionStatus: status ?? '',
//                                   hasPrevPrescription: false)));
//                         } else {
//                           Navigator.of(context).push(
//                             MaterialPageRoute(
//                                 builder: (context) =>
//                                     const PrescriptionUploadScreen()),
//                           );
//                         }
//                       }
//                       if (status == 'rejected') {
//                         var prevSta = prevPrescription['status'];
//                         if (isPrevPrescriptionValid &&
//                             prevPrescription['status'] == 'approved') {
//                           await sharedPreferencesService
//                               .saveMedicationStartDate(
//                                   prevPrescription['test_date']);
//                           CleverTapAnalytic.trackEvent("WELLNESS_TO_RYBELSUS_NAVIGATION",{});
//                           Navigator.of(context).push(MaterialPageRoute(
//                               builder: (context) => RybelsusMainScreen(
//                                   profileImage: _cachedProfileImageUrl,
//                                   withinLast15Days: true,
//                                   prescriptionStatus: status ?? '',
//                                   hasPrevPrescription: false)));
//                         } else {
//                           Navigator.of(context).push(MaterialPageRoute(
//                               builder: (context) =>
//                                   const PrescriptionRejectionScreen()));
//                         }
//                       }
//                       if (status == null) {
//                         SharedPreferences? _prefs =
//                             await SharedPreferences.getInstance();
//                         final userJson = _prefs!.getString('user_start');
//                         String name = "", phone = "";
//                         if (userJson != null) {
//                           final Map<String, dynamic> userMap =
//                               jsonDecode(userJson); // Decode JSON string
//                           name = userMap["name"];
//                           phone = userMap["phone"];
//                         }
//                         if (isPrevPrescriptionValid &&
//                                 prevPrescription['status'] == 'approved' ||
//                             phone == "9999449999" ||
//                             phone == "9999559999") {
//                           if (phone != "9999449999" && phone != "9999559999")
//                             await sharedPreferencesService
//                                 .saveMedicationStartDate(
//                                     prevPrescription['test_date']);
//                           CleverTapAnalytic.trackEvent("WELLNESS_TO_RYBELSUS_NAVIGATION",{});
//                           Navigator.of(context).push(MaterialPageRoute(
//                               builder: (context) => RybelsusMainScreen(
//                                   profileImage: _cachedProfileImageUrl,
//                                   withinLast15Days: false,
//                                   prescriptionStatus: status ?? '',
//                                   hasPrevPrescription: false)));
//                         } else {
//                           Navigator.of(context).push(MaterialPageRoute(
//                               builder: (context) =>
//                                   const PrescriptionSuccessScreen()));
//                         }
//                       }
//                     }
//                   } else {
//                     Navigator.of(context).push(MaterialPageRoute(
//                         builder: (context) =>
//                             const PrescriptionUploadScreen()));
//                   }
//                 }
//               } catch (e) {
//               }
//             }
//           },
//         ),
//       ),
//       actions: [
//         if (!_isSearchExpanded) ...[
//           CircleAvatar(
//             foregroundColor: Colors.black,
//             backgroundColor: Colors.white,
//             radius: 16,
//             child: IconButton(
//               icon: const Icon(
//                 Icons.search,
//                 size: 16,
//               ),
//               onPressed: () {
//                 setState(() {
//                   _isSearchExpanded = true;
//                 });
//               },
//             ),
//           ),
//           const Gap(W: 4),
//         ],
//         IconButton(
//           icon: BlocBuilder<UpdateProfilePicCubit, UpdateProfilePicState>(
//             builder: (context, state) {
//               return ClipOval(
//                 child: _isProfileImageLoading
//                   ? CircularProgressIndicator(
//                       color: isDarkMode ? Colors.white : AppThemes.primaryColor,
//                     )
//                   : (_cachedProfileImageUrl.isEmpty
//                       ? SvgPicture.asset(
//                           "assets/icons/profile_icon.svg",
//                           width: 32,
//                           height: 32,
//                         )
//                       : CachedNetworkImage(
//                           imageUrl: '${ApiConstants.baseImageUrl}/$_cachedProfileImageUrl',
//                           placeholder: (context, url) => CircularProgressIndicator(
//                             color: isDarkMode ? Colors.white : AppThemes.primaryColor,
//                           ),
//                           width: 32,
//                           height: 32,
//                           fit: BoxFit.cover,
//                         )
//                   ),
//               );
//             },
//           ),
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const GeneralProfileScreen(
//                   rybelsusCertified: false,
//                 ),
//               ),
//             ).then((_) {
//               fetchProfileImage();
//             }); 
//           },
//         )
//       ],
//     );
//   }
// }

// final _navItems = [
//   const _NavItemData('assets/icons/home_ic.png', 'Home'),
//   const _NavItemData('assets/icons/ted_talks_ic.png', 'TAD Talks'),
//   const _NavItemData('assets/icons/dia_world_ic.png', 'DIA-World'),
//   const _NavItemData('assets/icons/di_arts_ic.png', 'DI-Arts'),
//   const _NavItemData('assets/icons/novo_run_ic.png', 'Novo Run'),
// ];

// class _NavItemData {
//   final String iconPath;
//   final String label;

//   const _NavItemData(this.iconPath, this.label);
// }





