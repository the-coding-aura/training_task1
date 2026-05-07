# Voter Registration Training - Setup Guide

## Project Overview

This is a Day 01 training project that demonstrates Flutter environment/flavor configuration following the master project architecture. The app can run in 4 different environments (PROD, UAT, DEV, MOCK) with different configurations.

## Prerequisites

Before you start, ensure you have:

- **Flutter SDK** installed (version 3.0+)
- **Android Studio** or **VS Code** with Flutter plugin
- **Android SDK** (API 21-34)
- **Java JDK** 17+
- **Git** for version control

### Quick Environment Check

```powershell
# Check Flutter
flutter --version

# Check Doctor
flutter doctor -v
```

All checks should show ✓ (green checkmarks).

---

## Project Structure

```
voter_registration_training/
├── .vscode/
│   └── launch.json                  # VS Code / Cursor: run each flavor (F5)
├── lib/
│   ├── app_config.dart              # Singleton configuration class
│   ├── main.dart                    # Main entry point with flavor detection
│   └── environments/                # Environment configurations
│       ├── prod.dart                # Production config
│       ├── uat.dart                 # UAT config
│       ├── dev.dart                 # Development config
│       └── mock.dart                # Mock/local config
├── android/
│   └── app/
│       ├── build.gradle.kts         # Android flavor configuration
│       └── src/
│           ├── main/
│           │   ├── AndroidManifest.xml
│           │   └── kotlin/.../MainActivity.kt  # Flavor method channel
│           ├── PROD/
│           │   └── AndroidManifest.xml
│           ├── UAT/
│           │   ├── AndroidManifest.xml
│           │   └── res/drawable/ic_launcher_env.xml (orange tint)
│           ├── DEV/
│           │   ├── AndroidManifest.xml
│           │   └── res/drawable/ic_launcher_env.xml (blue tint)
│           └── MOCK/
│               ├── AndroidManifest.xml
│               └── res/drawable/ic_launcher_env.xml (purple tint)
└── SETUP_GUIDE.md                   # This file
```

---

## Environment Architecture

### 1. AppConfig (Singleton Pattern)

**File:** `lib/app_config.dart`

The `AppConfig` class is a singleton that holds environment-specific configuration:

```dart
class AppConfig {
  final String appName;        // App display name
  final String flavorName;     // PROD/UAT/DEV/MOCK
  final String apiBaseUrl;     // API endpoint
  final bool useMock;          // Enable mock data?
  
  static AppConfig get instance => _instance!;
}
```

**Key Features:**
- ✅ Single source of truth for environment config
- ✅ Initialized once at app startup
- ✅ Accessible globally via `AppConfig.instance`
- ✅ Type-safe configuration

### 2. Environment Files

**Location:** `lib/environments/*.dart`

Each environment has its own initialization function:

| File | Function | App Name | API URL | Mock Mode |
|------|----------|----------|---------|-----------|
| `prod.dart` | `startPROD()` | "Voter Registration" | https://api.production.com | ❌ Off |
| `uat.dart` | `startUAT()` | "Voter Registration [UAT]" | https://api.uat.com | ❌ Off |
| `dev.dart` | `startDEV()` | "Voter Registration [DEV]" | https://api.dev.com | ❌ Off |
| `mock.dart` | `startMOCK()` | "Voter Registration [MOCK]" | http://localhost:3000 | ✅ On |

**Example:** `lib/environments/dev.dart`

```dart
import '../app_config.dart';

void startDEV() {
  AppConfig.getInstance(
    appName: 'Voter Registration [DEV]',
    flavorName: 'DEV',
    apiBaseUrl: 'https://api.dev.com',
    useMock: false,
  );
}
```

### 3. Main Entry Point with Flavor Detection

**File:** `lib/main.dart`

The main function detects the current flavor using a **Method Channel** to communicate with native Android code:

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Get flavor from native Android
  await const MethodChannel('flavor')
      .invokeMethod<String>('getFlavor')
      .then((String? flavor) {
    if (flavor == 'PROD') {
      startPROD();
    } else if (flavor == 'UAT') {
      startUAT();
    } else if (flavor == 'DEV') {
      startDEV();
    } else if (flavor == 'MOCK') {
      startMOCK();
    } else {
      startMOCK();  // Default fallback
    }
  }).catchError((error) {
    startMOCK();  // Error fallback
  });

  runApp(const MyApp());
}
```

**Flow:**
1. Flutter app starts
2. Method channel calls `getFlavor()` on native side
3. Android returns `BuildConfig.FLAVOR` (PROD/UAT/DEV/MOCK)
4. Corresponding `start<FLAVOR>()` function is called
5. `AppConfig` singleton is initialized
6. App runs with that configuration

### 4. Android Flavor Configuration

**File:** `android/app/build.gradle.kts`

Android product flavors define 4 build variants.

**Android Gradle Plugin 8+:** `BuildConfig` is not generated unless you opt in. This project sets `buildFeatures { buildConfig = true }` so `MainActivity` can read `BuildConfig.FLAVOR`. Flavors are defined like this (excerpt; see the full file for `defaultConfig`, `buildTypes`, and so on):

```kotlin
android {
    namespace = "com.example.voter_registration_training"

    buildFeatures {
        buildConfig = true
    }

    flavorDimensions += "environment"
    productFlavors {
        create("PROD") {
            dimension = "environment"
            applicationIdSuffix = ""                    // com.example.voter_registration_training
            manifestPlaceholders["appName"] = "Voter Registration"
        }
        create("UAT") {
            dimension = "environment"
            applicationIdSuffix = ".uat"                // com.example.voter_registration_training.uat
            manifestPlaceholders["appName"] = "Voter Registration [UAT]"
        }
        create("DEV") {
            dimension = "environment"
            applicationIdSuffix = ".dev"                // com.example.voter_registration_training.dev
            manifestPlaceholders["appName"] = "Voter Registration [DEV]"
        }
        create("MOCK") {
            dimension = "environment"
            applicationIdSuffix = ".mock"               // com.example.voter_registration_training.mock
            manifestPlaceholders["appName"] = "Voter Registration [MOCK]"
        }
    }
}
```

**Benefits:**
- ✅ Different app IDs allow side-by-side installation
- ✅ Different app names in launcher
- ✅ Separate data/storage per flavor
- ✅ Can install all 4 on one device simultaneously

### 5. MainActivity (Method Channel Handler)

**File:** `android/app/src/main/kotlin/com/example/voter_registration_training/MainActivity.kt`

The native Android code provides the flavor name to Flutter:

```kotlin
class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "flavor"
        ).setMethodCallHandler { call, result ->
            if (call.method == "getFlavor") {
                result.success(BuildConfig.FLAVOR)  // Returns "PROD", "UAT", "DEV", or "MOCK"
            } else {
                result.notImplemented()
            }
        }
    }
}
```

**How It Works:**
1. Flutter calls `MethodChannel('flavor').invokeMethod('getFlavor')`
2. Android `MainActivity` receives the call
3. Returns `BuildConfig.FLAVOR` (generated by Android Gradle Plugin at build time when `buildFeatures.buildConfig` is enabled; see section 4)
4. Flutter receives the flavor string
5. Initializes appropriate environment

### 6. Flavor-Specific Manifests

**Location:** `android/app/src/<FLAVOR>/AndroidManifest.xml`

Each flavor can override app properties:

**PROD:** Uses default app icon

```xml
<manifest>
    <application android:label="Voter Registration">
    </application>
</manifest>
```

**UAT/DEV/MOCK:** Use tinted icons

```xml
<manifest>
    <application 
        android:label="Voter Registration [UAT]"
        android:icon="@drawable/ic_launcher_env">
    </application>
</manifest>
```

### 7. App Icon Tinting

**Location:** `android/app/src/<FLAVOR>/res/drawable/ic_launcher_env.xml`

Non-PROD flavors have colored icons for easy identification:

| Flavor | Color | Hex Code | Icon File |
|--------|-------|----------|-----------|
| PROD | Blue (default) | - | Default `ic_launcher` |
| UAT | Orange | #F57C00 | `UAT/res/drawable/ic_launcher_env.xml` |
| DEV | Blue | #1976D2 | `DEV/res/drawable/ic_launcher_env.xml` |
| MOCK | Purple | #7B1FA2 | `MOCK/res/drawable/ic_launcher_env.xml` |

**Example:** `DEV/res/drawable/ic_launcher_env.xml`

```xml
<?xml version="1.0" encoding="utf-8"?>
<bitmap xmlns:android="http://schemas.android.com/apk/res/android"
    android:gravity="center"
    android:src="@mipmap/ic_launcher"
    android:tint="#1976D2" />
```

---

## Running the Project

### Step 1: Install Dependencies

```powershell
cd voter_registration_training
flutter pub get
```

### Step 2: Run Specific Flavor

#### Option A: Using Flutter Command

```powershell
# Run MOCK (default for development)
flutter run --flavor MOCK

# Run DEV
flutter run --flavor DEV

# Run UAT
flutter run --flavor UAT

# Run PROD
flutter run --flavor PROD
```

#### Option B: Using Android Studio

1. Open `android` folder in Android Studio
2. Select Build Variant: **Build** → **Select Build Variant**
3. Choose: `mockDebug`, `devDebug`, `uatDebug`, or `prodDebug`
4. Click **Run**

#### Option C: Using VS Code or Cursor

This repo includes **`.vscode/launch.json`** (same pattern as the main voter registration project). It is **not** `launchSettings.json` (that file is for ASP.NET); Flutter/Dart uses `launch.json` with `--flavor` arguments.

1. Open the **Run and Debug** view (`Ctrl+Shift+D` / `Cmd+Shift+D`).
2. In the configuration dropdown at the top, choose **DEV**, **UAT**, **PROD**, or **MOCK**.
3. Press **F5** or click the green **Start Debugging** button.

Each configuration runs `lib/main.dart` with the matching `--flavor` flag.

### Step 3: Verify App is Running

You should see a screen with:
- ✅ App name in title bar (e.g., "Voter Registration [DEV]")
- ✅ Environment name (PROD/UAT/DEV/MOCK)
- ✅ API Base URL
- ✅ Mock mode status
- ✅ Color-coded UI matching the flavor

---

## Testing All Flavors

### Test 1: Run Each Flavor

```powershell
# Test MOCK
flutter run --flavor MOCK
# Expected: Purple UI, Mock Mode ON, localhost URL

# Test DEV
flutter run --flavor DEV
# Expected: Light Blue UI, Mock Mode OFF, dev API URL

# Test UAT
flutter run --flavor UAT
# Expected: Orange UI, Mock Mode OFF, UAT API URL

# Test PROD
flutter run --flavor PROD
# Expected: Blue UI, Mock Mode OFF, production API URL
```

### Test 2: Build APKs for All Flavors

```powershell
# Build APKs
flutter build apk --flavor PROD
flutter build apk --flavor UAT
flutter build apk --flavor DEV
flutter build apk --flavor MOCK
```

APKs will be in: `build\app\outputs\flutter-apk\`

### Test 3: Install Side-by-Side

```powershell
# Install all 4 APKs on one device
adb install build\app\outputs\flutter-apk\app-prod-release.apk
adb install build\app\outputs\flutter-apk\app-uat-release.apk
adb install build\app\outputs\flutter-apk\app-dev-release.apk
adb install build\app\outputs\flutter-apk\app-mock-release.apk
```

All 4 apps will appear in the launcher with:
- Different names
- Different icons (colors)
- Separate data storage

---

## Troubleshooting

### Issue 1: "Flavor channel error"

**Symptoms:** App crashes on startup with method channel error

**Solution:**
1. Ensure `MainActivity.kt` is in the correct package folder
2. Run `flutter clean`
3. Rebuild: `flutter run --flavor MOCK`

### Issue 2: "Unresolved reference 'BuildConfig'" or "BuildConfig.FLAVOR not found"

**Symptoms:** Kotlin compile fails during `compile*ReleaseKotlin` / `compile*DebugKotlin` (common after upgrading to **Android Gradle Plugin 8+**).

**Cause:** AGP 8 disables generating the `BuildConfig` class unless you enable it.

**Solution:**
1. In `android/app/build.gradle.kts`, inside the `android { }` block, ensure:
   ```kotlin
   buildFeatures {
       buildConfig = true
   }
   ```
2. Sync Gradle: open the `android` folder in Android Studio → **File** → **Sync Project with Gradle Files** (or run your build again from the IDE).
3. If it still fails: `flutter clean`, then `flutter pub get`, then `flutter run --flavor MOCK` (or your flavor).

### Issue 3: Icons not showing correct colors

**Symptoms:** All flavors have same icon

**Solution:**
1. Verify drawable files exist in correct locations
2. Check manifest references `@drawable/ic_launcher_env`
3. Uninstall old app: `adb uninstall com.example.voter_registration_training.dev`
4. Reinstall: `flutter run --flavor DEV`

### Issue 4: Wrong flavor detected

**Symptoms:** App shows MOCK config when running DEV

**Solution:**
1. Specify flavor explicitly: `flutter run --flavor DEV`
2. Check Android Studio build variant selection
3. Clear app data: **Settings** → **Apps** → **Voter Registration** → **Clear Data**

---

## Key Learning Points

### 1. Singleton Pattern
`AppConfig` demonstrates the singleton pattern for global configuration management.

### 2. Method Channels
Communication between Flutter (Dart) and native Android (Kotlin) code using platform channels.

### 3. Build Variants
Android product flavors create multiple app variants from a single codebase.

### 4. Resource Overriding
Flavor-specific resources (manifests, drawables) override default resources.

### 5. Dependency Injection
Environment configuration is injected at app startup, not hardcoded.

---

## Next Steps

After successfully running all 4 flavors:

✅ **Completed:** Day 01 - Environment Setup

**Proceed to:**
- Day 02: Theme and Color System
- Day 03: Responsive UI with MediaQuery
- Day 04: TextInput and Form Field Basics

---

## Quick Reference Commands

```powershell
# Get dependencies
flutter pub get

# Clean project
flutter clean

# Run flavors
flutter run --flavor MOCK
flutter run --flavor DEV
flutter run --flavor UAT
flutter run --flavor PROD

# Build APKs
flutter build apk --flavor MOCK --debug
flutter build apk --flavor DEV --release
flutter build apk --flavor UAT --release
flutter build apk --flavor PROD --release

# Check devices
flutter devices

# Check doctor
flutter doctor -v

# Analyze code
flutter analyze

# List installed apps
adb shell pm list packages | grep voter_registration

# Uninstall all flavors
adb uninstall com.example.voter_registration_training
adb uninstall com.example.voter_registration_training.dev
adb uninstall com.example.voter_registration_training.uat
adb uninstall com.example.voter_registration_training.mock
```

---

## Project Summary

| Aspect | Implementation |
|--------|---------------|
| **Architecture** | Singleton AppConfig + Environment Functions |
| **Flavors** | 4 (PROD, UAT, DEV, MOCK) |
| **Flavor Detection** | Method Channel (Flutter ↔ Android); `BuildConfig.FLAVOR` from Gradle |
| **IDE run configs** | `.vscode/launch.json` (DEV / UAT / PROD / MOCK) |
| **Configuration** | Centralized in `AppConfig` class |
| **App IDs** | Different per flavor (side-by-side install) |
| **Icons** | Tinted for non-PROD flavors |
| **API URLs** | Environment-specific |
| **Mock Mode** | Enabled only for MOCK flavor |

---

**Author:** Day 01 Training Project  
**Version:** 1.0  
**Last Updated:** May 2026  
**Flutter Version:** 3.x+  
**Minimum Android API:** 21  
**Target Android API:** 34
