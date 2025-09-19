// import 'dart:io';

// import 'package:device_info_plus/device_info_plus.dart';

// Future<Map<String, String>> getDeviceInfo() async {
//   final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
//   String deviceId, deviceType, deviceVersion;

//   if (Platform.isAndroid) {
//     AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
//     deviceId = androidInfo.id;
//     deviceType = "Android";
//     deviceVersion = androidInfo.version.release;
//   } else if (Platform.isIOS) {
//     IosDeviceInfo iosInfo = await deviceInfoPlugin.iosInfo;
//     deviceId = iosInfo.identifierForVendor ?? "unknown";
//     deviceType = "iOS";
//     deviceVersion = iosInfo.systemVersion;
//   } else {
//     deviceId = "unknown";
//     deviceType = "unknown";
//     deviceVersion = "unknown";
//   }

//   return {
//     "deviceId": deviceId,
//     "deviceType": deviceType,
//     "deviceVersion": deviceVersion,
//   };
// }
