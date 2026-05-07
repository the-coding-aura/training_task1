import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_config.dart';
import 'environments/dev.dart';
import 'environments/mock.dart';
import 'environments/prod.dart';
import 'environments/uat.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await const MethodChannel('flavor')
      .invokeMethod<String>('getFlavor')
      .then((String? flavor) {
    if (kDebugMode) print('STARTED WITH FLAVOR $flavor');
    if (flavor == 'PROD') {
      startPROD();
    } else if (flavor == 'UAT') {
      startUAT();
    } else if (flavor == 'DEV') {
      startDEV();
    } else if (flavor == 'MOCK') {
      startMOCK();
    } else {
      startMOCK();
    }
  }).catchError((error) {
    if (kDebugMode) debugPrint('FAILED TO LOAD FLAVOR: $error');
    startMOCK();
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.instance;

    return MaterialApp(
      title: config.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.instance;

    return Scaffold(
      appBar: AppBar(
        title: Text(config.appName),
        backgroundColor: _getFlavorColor(config.flavorName),
        elevation: 2,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.how_to_vote,
                size: 100,
                color: _getFlavorColor(config.flavorName),
              ),
              const SizedBox(height: 30),
              Text(
                'Day 01 Training Project',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              _InfoCard(
                title: 'Environment',
                value: config.flavorName,
                color: _getFlavorColor(config.flavorName),
              ),
              const SizedBox(height: 12),
              _InfoCard(
                title: 'App Name',
                value: config.appName,
                color: Colors.grey.shade700,
              ),
              const SizedBox(height: 12),
              _InfoCard(
                title: 'API Base URL',
                value: config.apiBaseUrl,
                color: Colors.grey.shade700,
              ),
              const SizedBox(height: 12),
              _InfoCard(
                title: 'Mock Mode',
                value: config.useMock ? 'ENABLED' : 'DISABLED',
                color: config.useMock ? Colors.orange : Colors.green,
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _getFlavorColor(config.flavorName).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _getFlavorColor(config.flavorName),
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: _getFlavorColor(config.flavorName),
                      size: 48,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Setup Complete!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Day 01 - Environment Configured Successfully',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Read SETUP_GUIDE.md for complete instructions',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade500,
                      fontStyle: FontStyle.italic,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getFlavorColor(String flavor) {
    switch (flavor) {
      case 'PROD':
        return Colors.blue;
      case 'UAT':
        return Colors.orange;
      case 'DEV':
        return Colors.lightBlue;
      case 'MOCK':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _InfoCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}
