import 'package:shared_preferences/shared_preferences.dart';

class AppConfig {
  static late SharedPreferences _prefs;
  
  static Future<void> loadConfig() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Getters
  static SharedPreferences get prefs => _prefs;

  // Environment
  static bool get isProduction => const bool.fromEnvironment('dart.vm.product');
  static bool get isDevelopment => !isProduction;

  // API Configuration
  static String get apiBaseUrl {
  if (isDevelopment) {
    return 'http://127.0.0.1:8000/api/v1';
  }
  return 'https://sizeseeker-api.onrender.com/api/v1';
}

  // Feature Flags
  static bool get enableAnalytics => true;
  static bool get enableCrashReporting => isProduction;
  static bool get enableDebugLogging => isDevelopment;

  // App Version
  static const String appVersion = '1.0.0';
  static const int buildNumber = 1;
}