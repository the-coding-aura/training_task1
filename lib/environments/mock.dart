import '../app_config.dart';

void startMOCK() {
  AppConfig.getInstance(
    appName: 'Voter Registration [MOCK]',
    flavorName: 'MOCK',
    apiBaseUrl: 'http://localhost:3000',
    useMock: true,
  );
}
