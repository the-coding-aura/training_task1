# Voter Registration Training Project

🎯 **Day 01 Training Project** - Flutter Environment Configuration Master

This project demonstrates professional Flutter flavor/environment setup following industry best practices.

## ✨ Features

- ✅ **4 Environments:** PROD, UAT, DEV, MOCK
- ✅ **Method Channel:** Flutter ↔ Android native communication
- ✅ **Singleton Config:** Centralized environment management
- ✅ **Side-by-Side Install:** Different app IDs per flavor
- ✅ **Visual Identification:** Color-coded icons per environment
- ✅ **Mock Mode:** Local development without backend

## 🚀 Quick Start

### Run the App

```powershell
# Install dependencies
flutter pub get

# Run MOCK environment (recommended for first run)
flutter run --flavor MOCK

# Run other environments
flutter run --flavor DEV
flutter run --flavor UAT
flutter run --flavor PROD
```

### Expected Output

You'll see a screen showing:
- Environment name (PROD/UAT/DEV/MOCK)
- App name with environment suffix
- API base URL
- Mock mode status
- Color-coded UI:
  - 🔵 PROD = Blue
  - 🟠 UAT = Orange
  - 🔵 DEV = Light Blue
  - 🟣 MOCK = Purple

## 📚 Documentation

For complete setup instructions, architecture explanation, and troubleshooting:

**📖 [Read SETUP_GUIDE.md](./SETUP_GUIDE.md)**

The guide covers:
- Project structure
- Environment architecture
- Flavor configuration
- Method channels
- Android setup
- Testing procedures
- Troubleshooting

## 📁 Project Structure

```
lib/
├── app_config.dart          # Singleton configuration
├── main.dart                # Entry point with flavor detection
└── environments/            # Environment configs
    ├── prod.dart           # Production
    ├── uat.dart            # UAT
    ├── dev.dart            # Development
    └── mock.dart           # Mock/Local

android/app/
├── build.gradle.kts        # Flavor configuration
├── src/
│   ├── main/kotlin/        # MainActivity with method channel
│   ├── PROD/               # PROD resources
│   ├── UAT/                # UAT resources + tinted icon
│   ├── DEV/                # DEV resources + tinted icon
│   └── MOCK/               # MOCK resources + tinted icon
```

## 🎯 Learning Objectives

This project teaches:
- ✅ Singleton design pattern
- ✅ Platform channels (Flutter ↔ Native)
- ✅ Android product flavors
- ✅ Resource overriding
- ✅ Environment-based configuration
- ✅ Multi-variant builds

## 🔧 Build Commands

```powershell
# Debug APKs (for testing)
flutter build apk --flavor MOCK --debug
flutter build apk --flavor DEV --debug

# Release APKs (for distribution)
flutter build apk --flavor UAT --release
flutter build apk --flavor PROD --release
```

## 🧪 Testing

### Test All Flavors

```powershell
# Run each flavor and verify:
flutter run --flavor MOCK   # Purple UI, Mock Mode ON
flutter run --flavor DEV    # Blue UI, Mock Mode OFF
flutter run --flavor UAT    # Orange UI, Mock Mode OFF
flutter run --flavor PROD   # Blue UI, Mock Mode OFF
```

### Install Side-by-Side

All 4 flavors can be installed simultaneously on one device:

```powershell
flutter build apk --flavor PROD
flutter build apk --flavor UAT
flutter build apk --flavor DEV
flutter build apk --flavor MOCK

# Install all (they have different package IDs)
adb install build/app/outputs/flutter-apk/app-prod-release.apk
adb install build/app/outputs/flutter-apk/app-uat-release.apk
adb install build/app/outputs/flutter-apk/app-dev-release.apk
adb install build/app/outputs/flutter-apk/app-mock-release.apk
```

## 🐛 Troubleshooting

### Method Channel Error

```powershell
flutter clean
flutter pub get
flutter run --flavor MOCK
```

### Icons Not Colored

```powershell
# Uninstall old app
adb uninstall com.example.voter_registration_training.dev

# Reinstall
flutter run --flavor DEV
```

### Gradle Build Failed

```powershell
cd android
./gradlew clean
cd ..
flutter clean
flutter run --flavor MOCK
```

For more troubleshooting, see [SETUP_GUIDE.md](./SETUP_GUIDE.md#troubleshooting).

## 📊 Environment Configuration

| Environment | App Name | API URL | Mock Mode | Icon Color |
|------------|----------|---------|-----------|------------|
| **PROD** | Voter Registration | https://api.production.com | ❌ Off | 🔵 Blue (default) |
| **UAT** | Voter Registration [UAT] | https://api.uat.com | ❌ Off | 🟠 Orange |
| **DEV** | Voter Registration [DEV] | https://api.dev.com | ❌ Off | 🔵 Light Blue |
| **MOCK** | Voter Registration [MOCK] | http://localhost:3000 | ✅ On | 🟣 Purple |

## 🎓 Next Steps

After completing this project:

1. ✅ Understand flavor architecture
2. ✅ Know how to add new environments
3. ✅ Understand method channels
4. ✅ Can build multi-variant apps

**Proceed to:** Day 02 - Theme and Color System

## 📋 Requirements

- Flutter SDK 3.0+
- Android SDK API 21-34
- Java JDK 17+
- Android Studio or VS Code

## 📄 License

This is a training project for learning Flutter environment configuration.

## 🤝 Contributing

This is a training project. Use it as a reference for your own implementations.

## 📞 Support

For questions or issues:
1. Check [SETUP_GUIDE.md](./SETUP_GUIDE.md)
2. Run `flutter doctor -v`
3. Review Flutter documentation

---

**Happy Learning! 🚀**

Made with ❤️ for Flutter training
