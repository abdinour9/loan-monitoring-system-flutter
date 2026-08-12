import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;

class Environment {
  // Environment types
  static const String development = 'development';
  static const String production = 'production';

  // Current environment - change this when deploying
  static const String current = development;

  // Base URLs for different platforms (development)
  static const Map<String, String> devBaseUrls = {
    'web': 'http://localhost:5000',
    'android_emulator': 'http://10.0.2.2:5000',
    'ios_simulator': 'http://localhost:5000',
    'android_physical': 'http://192.168.100.25:5000', // Your local IP for physical devices
    'ios_physical': 'http://192.168.100.25:5000',
    'desktop': 'http://localhost:5000',
  };

  // Production URL
  static const String productionBaseUrl = 'https://api.yourproduction.com';

  // Get current base URL with platform detection
  static String get baseUrl {
    // Production environment
    if (current == production) {
      return productionBaseUrl;
    }

    // Development environment - detect platform
    if (kIsWeb) {
      return devBaseUrls['web']!;
    }

    if (Platform.isAndroid) {
      // Check if running on emulator or physical device
      // You can add more sophisticated detection here
      return devBaseUrls['android_emulator']!;
    }

    if (Platform.isIOS) {
      return devBaseUrls['ios_simulator']!;
    }

    // Desktop (Windows, macOS, Linux)
    if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      return devBaseUrls['desktop']!;
    }

    // Fallback
    return devBaseUrls['web']!;
  }

  // Check environment
  static bool get isDevelopment => current == development;
  static bool get isProduction => current == production;

  // Debug method
  static void debugConfig() {
    print('🌐 Current Base URL: $baseUrl');
    print('📱 Platform: ${kIsWeb ? "Web" : Platform.operatingSystem}');
    print('🔧 Environment: $current');
    print('📦 Production Mode: $isProduction');
  }
}