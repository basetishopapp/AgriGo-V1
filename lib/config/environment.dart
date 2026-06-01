import 'package:flutter/foundation.dart';

enum Environment { development, staging, production }

class AppConfig {
  static const Environment environment = Environment.development;
  
  static bool get isDevelopment => environment == Environment.development;
  static bool get isStaging => environment == Environment.staging;
  static bool get isProduction => environment == Environment.production;
  
  static const String appName = 'AgriGo';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  static const String baseApiUrl = 'https://api.agrigo.local';
  static const int apiTimeoutSeconds = 30;
  
  // Feature Flags
  static const bool enableCrashlytics = true;
  static const bool enableAnalytics = true;
  static const bool enableOfflineMode = true;
  
  // Logging
  static bool get enableLogging => isDevelopment || isStaging;
  static bool get debugLogVerbose => isDevelopment && kDebugMode;
}
