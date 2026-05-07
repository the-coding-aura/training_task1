import '../app_config.dart';

void startUAT() {
  AppConfig.getInstance(
    appName: 'Voter Registration [UAT]',
    flavorName: 'UAT',
    apiBaseUrl: 'https://api.uat.com',
    useMock: false,
  );
}
