import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static final SharedPreferencesService _instance =
      SharedPreferencesService._internal();
  SharedPreferences? _prefs;

  factory SharedPreferencesService() {
    return _instance;
  }

  SharedPreferencesService._internal();

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveRefreshToken(String refreshToken) async {
    if (_prefs == null) await init();
    await _prefs!.setString('refresh_token', refreshToken);
  }

  Future<String?> getRefreshToken() async {
    if (_prefs == null) await init();
    return _prefs!.getString('refresh_token');
  }

  Future<void> saveAccessToken(String token) async {
    if (_prefs == null) await init();
    await _prefs!.setString('access_token', token);
  }

  Future<String?> getAccessToken() async {
    if (_prefs == null) await init();
    return _prefs!.getString('access_token');
  }

  Future<void> saveRybTherapyId(String token) async {
    if (_prefs == null) await init();
    await _prefs!.setString('ryb_therapyId', token);
  }

  Future<String?> getRybTherapyId() async {
    if (_prefs == null) await init();
    return _prefs!.getString('ryb_therapyId');
  }

  Future<void> clearCookies() async {
    if (_prefs == null) await init();
    await _prefs!.remove('cookies');
  }

  Future<void> clearRefreshToken() async {
    if (_prefs == null) await init();
    await _prefs!.remove('refresh_token');
  }

  Future<void> clearAccessToken() async {
    if (_prefs == null) await init();
    await _prefs!.remove('access_token');
  }

  Future<void> clearUserSelections() async {
    final prefs = await SharedPreferences.getInstance();
    // Clear any keys related to user selections
    await prefs.remove('health_goals');
    // Add any other selection-related keys that need to be cleared
  }

  // Future<void> saveUser(UserModel user) async {
  //   if (_prefs == null) await init();
  //   await _prefs!.setString('user', jsonEncode(user.toJson()));
  // }

  // Future<UserModel?> loadUser() async {
  //   if (_prefs == null) await init();
  //   final userJson = _prefs!.getString('user');
  //   if (userJson != null) {
  //     return UserModel.fromJson(jsonDecode(userJson));
  //   }
  //   return null;
  // }

  Future<void> clearUser() async {
    if (_prefs == null) await init();
    await _prefs!.remove('user');
  }

  // Future<void> saveUserStart(UserSaveDetails user) async {
  //   if (_prefs == null) await init();
  //   await _prefs!.setString('user_start', jsonEncode(user.toJson()));
  // }

  // Future<UserSaveDetails?> loadUserStart() async {
  //   if (_prefs == null) await init();
  //   final userJson = _prefs!.getString('user_start');
  //   if (userJson != null) {
  //     return UserSaveDetails.fromJson(jsonDecode(userJson));
  //   }
  //   return null;
  // }

  Future<void> clearUserStart() async {
    if (_prefs == null) await init();
    await _prefs!.remove('user_start');
  }

  // Future<void> saveHomeData(HomeModel home) async {
  //   if (_prefs == null) await init();
  //   await _prefs!.setString('home', jsonEncode(home.toJson()));
  // }

   

  // Future<HomeModel?> loadHomeData() async {
  //   if (_prefs == null) await init();
  //   final homeJson = _prefs!.getString('home');
  //   if (homeJson != null) {
  //     return HomeModel.fromJson(jsonDecode(homeJson));
  //   }
  //   return null;
  // }

  //  Future<void> saveRybHomeData(HomeModel home) async {
  //   if (_prefs == null) await init();
  //   await _prefs!.setString('rybhome', jsonEncode(home.toJson()));
  // }

  //   Future<HomeModel?> loadRybHomeData() async {
  //   if (_prefs == null) await init();
  //   final homeJson = _prefs!.getString('rybhome');
  //   if (homeJson != null) {
  //     return HomeModel.fromJson(jsonDecode(homeJson));
  //   }
  //   return null;
  // }

  static const String healthGoalsKey = 'health_goals';

  Future<void> saveHealthGoals(List<String> goals) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(healthGoalsKey, goals);
  }

  // Add this method to retrieve health goals later if needed
  Future<List<String>> getHealthGoals() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(healthGoalsKey) ?? [];
  }


  Future<void> saveConditions(String conditions) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('conditions', conditions);
  }

  Future <String> getConditions() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('conditions') ?? '';
  }



  Future<void> saveHeightAndWeight(String height, String weight) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("height", height);
    await prefs.setString("weight", weight);
  }

  // Add this method to retrieve health goals later if needed
  Future<(String, String)> getHeightAndWeight() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getString("height") ?? "", prefs.getString("weight") ?? "");
  }

  Future<void> saveProfileImage(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("profile_image", path);
  }

  // Add this method to retrieve health goals later if needed
  Future<String> getProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("profile_image") ?? "";
  }

  Future<void> clearHomeData() async {
    if (_prefs == null) await init();
    await _prefs!.remove('user');
  }

  Future<void> saveTherapyId(String therapyId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('therapy_id1', therapyId);
  }

  // Add this method to retrieve the therapy ID when needed
  Future<String?> getTherapyId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('therapy_id1');
  }

  Future<void> saveMedicationStartDate(String medicationStartDate) async {
    if (_prefs == null) await init();
    await _prefs!.setString('medication_start_date', medicationStartDate);
  }

  Future<String?> getMedicationStartDate() async {
    if (_prefs == null) await init();
    return _prefs!.getString('medication_start_date');
  }

  Future<void> saveMedicationReminder(String medicationReminder) async {
    if (_prefs == null) await init();
    await _prefs!.setString('medication_reminder', medicationReminder);
  }

  Future<String?> getMedicationReminder() async {
    if (_prefs == null) await init();
    return _prefs!.getString('medication_reminder');
  }

  Future<void> logout() async {
    if (_prefs == null) await init();
    //CleverTapAnalytic.trackEvent("LOGOUT_USER",{});
    final userJson = _prefs!.getString('user_start');
    String name = "", phone = "";
    if (userJson != null) {
      final Map<String, dynamic> userMap =
          jsonDecode(userJson); // Decode JSON string
      name = userMap["name"];
      phone = userMap["phone"];
    }
    // CleverTapAnalytic.trackEvent(
    //     "USER_LOGGED_OUT", {"username": name, "phonenumber": phone});
    await _prefs!.remove('user');
    await _prefs!.remove('access_token');
    await _prefs!.remove('refresh_token');
    await _prefs!.remove('home');
    await _prefs!.remove('user_start');
    await _prefs!.remove('RybelsusOpened');
  }

  Future<void> setRebelsusStatus(bool status) async {
    await _prefs?.setBool('RebelsusOpened', status);
  }

  Future<bool> getRebelsusStatus() async {
    return _prefs!.getBool("RebelsusOpened") ?? false;
  }
}
