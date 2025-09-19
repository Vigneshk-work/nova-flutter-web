
// import 'package:device_info_plus/device_info_plus.dart';
// import 'package:novo_website/core/constants/api_constants.dart';
// import 'package:novo_website/core/networks/dio.dart';
// import 'dart:io' show Platform;

// import '../constants/prefs.dart';
// import '../get_device_information.dart';

// class HelperService {
//   DioClient dioClient;

//   HelperService(this.dioClient);

//   // Simplified method that gets all user validation information in one call
//   Future<Map<String, bool>> validateUserSession() async {
//     Map<String, bool> result = {
//       'isValid': false,  // Will be true only if user exists, is not deleted, and device matches
//       'isDeleted': false,
//       'isDeviceMatched': false,
//     };

//     try {
//       SharedPreferencesService sharedPreferencesService = SharedPreferencesService();

//       // Get user details
//       // UserSaveDetails? userDetails = await sharedPreferencesService.loadUserStart();
//       final patientId = userDetails?.patientId.toString();
//       if (patientId == null) {
//         return result; // Can't validate if no user ID
//       }
//       final deviceInfo = await getDeviceInfo();
//       String currentDeviceId = deviceInfo["deviceId"]!;



//       final response = await dioClient.dio.get(
//           '${ApiConstants.baseUrl}/patient/$patientId');

//       if (response.statusCode == 200) {
//         final jsonResponse = response.data;

//         bool isDeleted = jsonResponse['data']['is_deleted'] == true;
//         result['isDeleted'] = isDeleted;

//         String savedDeviceId = jsonResponse['data']['device_id'] ?? '';
//         bool deviceMatched = savedDeviceId == currentDeviceId;
//         result['isDeviceMatched'] = deviceMatched;
//         result['isValid'] = !isDeleted && deviceMatched;
//       }

//       return result;
//     } catch (e) {
//       return result;
//     }
//   }

// }