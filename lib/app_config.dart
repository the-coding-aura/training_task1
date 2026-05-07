import 'package:flutter/foundation.dart';

class AppConfig {
  final String appName;
  final String flavorName;
  final String apiBaseUrl;
  final bool useMock;

  AppConfig._({
    required this.appName,
    required this.flavorName,
    required this.apiBaseUrl,
    required this.useMock,
  });

  static AppConfig? _instance;

  static AppConfig getInstance({
    required String appName,
    required String flavorName,
    required String apiBaseUrl,
    required bool useMock,
  }) {
    if (_instance == null) {
      _instance = AppConfig._(
        appName: appName,
        flavorName: flavorName,
        apiBaseUrl: apiBaseUrl,
        useMock: useMock,
      );
      if (kDebugMode) {
        print('APP CONFIGURED FOR: $flavorName');
      }
    }
    return _instance!;
  }

  static AppConfig get instance => _instance!;
}
