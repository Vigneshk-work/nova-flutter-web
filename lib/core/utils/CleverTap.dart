// import 'package:clevertap_plugin/clevertap_plugin.dart';

// class CleverTapAnalytic {
//   CleverTapAnalytic._();
//   static final CleverTapAnalytic _instance = CleverTapAnalytic._();

//   factory CleverTapAnalytic() {
//     return _instance;
//   }

//   static late final CleverTapPlugin _clevertap;

//   static Future<void> init() async {
//     try {
//       await CleverTapPlugin.initializeInbox();
//       await CleverTapPlugin.setDebugLevel(3);
//     } catch (e) {
//     }
//   }

//   static Future<void> pushUserProfile(String? username,String? phonenumber) async {
//     var profile = {
//       "username":username,
//       "phonenumber":phonenumber
//     };
//     await CleverTapPlugin.onUserLogin(profile);
//     String? cleverTapid=await CleverTapPlugin.getCleverTapID();
//   }

//   static Future<void> identifyUser(String? username,String? phonenumber) async{
//     var profile = {
//       "Identity":phonenumber,
//       "username":username,
//       "phonenumber":phonenumber
//     };
//     await CleverTapPlugin.onUserLogin(profile);
//   }

//   static Future<void> trackEvent(String eventName, [Map<String, dynamic>? eventData]) async{
//     await CleverTapPlugin.recordEvent(eventName, eventData as Map<String,dynamic>);
//   }

// }
