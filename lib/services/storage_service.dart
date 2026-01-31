import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';

class StorageService {
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  static late SharedPreferences _prefs;
  
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  // Secure storage for tokens
  static Future<void> saveAccessToken(String token) async {
    await _secureStorage.write(key: AppConstants.keyAccessToken, value: token);
  }
  
  static Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: AppConstants.keyAccessToken);
  }
  
  static Future<void> saveRefreshToken(String token) async {
    await _secureStorage.write(key: AppConstants.keyRefreshToken, value: token);
  }
  
  static Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: AppConstants.keyRefreshToken);
  }
  
  static Future<void> saveTokens(String accessToken, String refreshToken) async {
    await saveAccessToken(accessToken);
    await saveRefreshToken(refreshToken);
  }
  
  static Future<void> clearTokens() async {
    await _secureStorage.delete(key: AppConstants.keyAccessToken);
    await _secureStorage.delete(key: AppConstants.keyRefreshToken);
    await _prefs.remove(AppConstants.keyUserId);
    await _prefs.remove(AppConstants.keyUserEmail);
  }
  
  // User data
  static Future<void> saveUserId(String userId) async {
    await _prefs.setString(AppConstants.keyUserId, userId);
  }
  
  static String? getUserId() {
    return _prefs.getString(AppConstants.keyUserId);
  }
  
  static Future<void> saveUserEmail(String email) async {
    await _prefs.setString(AppConstants.keyUserEmail, email);
  }
  
  static String? getUserEmail() {
    return _prefs.getString(AppConstants.keyUserEmail);
  }
  
  // Profile data
  static Future<void> saveDefaultProfileId(String profileId) async {
    await _prefs.setString(AppConstants.keyDefaultProfileId, profileId);
  }
  
  static String? getDefaultProfileId() {
    return _prefs.getString(AppConstants.keyDefaultProfileId);
  }
  
  // Onboarding
  static Future<void> setOnboardingComplete() async {
    await _prefs.setBool('onboarding_complete', true);
  }
  
  static bool hasCompletedOnboarding() {
    return _prefs.getBool('onboarding_complete') ?? false;
  }
  
  // App state
  static Future<void> saveLastSyncTime(DateTime time) async {
    await _prefs.setString('last_sync_time', time.toIso8601String());
  }
  
  static DateTime? getLastSyncTime() {
    final timeStr = _prefs.getString('last_sync_time');
    return timeStr != null ? DateTime.parse(timeStr) : null;
  }
  
  // Clear all data
  static Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    await _prefs.clear();
  }
}
