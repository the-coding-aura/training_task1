import '../app_config.dart';

void startPROD() {
  AppConfig.getInstance(
    appName: 'Voter Registration',
    flavorName: 'PROD',
    apiBaseUrl: 'https://api.production.com',
    useMock: false,
  );
}
