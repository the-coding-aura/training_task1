# 🚀 Quick Reference Card

## Run Commands

```powershell
# Run flavors
flutter run --flavor MOCK
flutter run --flavor DEV
flutter run --flavor UAT
flutter run --flavor PROD

# Build APKs
flutter build apk --flavor MOCK
flutter build apk --flavor DEV
flutter build apk --flavor UAT
flutter build apk --flavor PROD

# Maintenance
flutter clean
flutter pub get
flutter doctor -v
flutter analyze
```

## Environment Details

| Flavor | App Name | API URL | Mock | Color |
|--------|----------|---------|------|-------|
| PROD | Voter Registration | api.production.com | ❌ | 🔵 Blue |
| UAT | Voter Registration [UAT] | api.uat.com | ❌ | 🟠 Orange |
| DEV | Voter Registration [DEV] | api.dev.com | ❌ | 🔵 Light Blue |
| MOCK | Voter Registration [MOCK] | localhost:3000 | ✅ | 🟣 Purple |

## Key Files

| File | Purpose |
|------|---------|
| `lib/app_config.dart` | Singleton config |
| `lib/main.dart` | Entry + flavor detection |
| `lib/environments/*.dart` | Environment configs |
| `android/app/build.gradle.kts` | Android flavors |
| `MainActivity.kt` | Method channel |

## Package IDs

```
com.example.voter_registration_training        (PROD)
com.example.voter_registration_training.uat    (UAT)
com.example.voter_registration_training.dev    (DEV)
com.example.voter_registration_training.mock   (MOCK)
```

## Uninstall Commands

```powershell
adb uninstall com.example.voter_registration_training
adb uninstall com.example.voter_registration_training.uat
adb uninstall com.example.voter_registration_training.dev
adb uninstall com.example.voter_registration_training.mock
```

## Troubleshooting

```powershell
# Method channel error
flutter clean && flutter pub get && flutter run --flavor MOCK

# Gradle error
cd android && ./gradlew clean && cd .. && flutter clean

# Icon not updating
adb uninstall <package_id> && flutter run --flavor <FLAVOR>
```

## Usage Example

```dart
// Access config anywhere in app
final config = AppConfig.instance;

print(config.flavorName);  // "DEV"
print(config.appName);     // "Voter Registration [DEV]"
print(config.apiBaseUrl);  // "https://api.dev.com"
print(config.useMock);     // false
```

## Architecture Flow

```
1. App starts (main.dart)
2. Method channel calls Android
3. Android returns flavor name
4. Corresponding start<FLAVOR>() called
5. AppConfig initialized
6. App runs with that config
```

---

**📖 Full Guide:** SETUP_GUIDE.md  
**✅ Checklist:** CHECKLIST.md  
**📘 Overview:** README.md
