import '../app_config.dart';

void startDEV() {
  AppConfig.getInstance(
    appName: 'Voter Registration [DEV]',
    flavorName: 'DEV',
    apiBaseUrl: 'https://api.dev.com',
    useMock: false,
  );
}
