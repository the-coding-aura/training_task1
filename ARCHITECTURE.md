# 🏗️ Architecture Diagram

## System Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                     Flutter Application                         │
│                                                                 │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                      main.dart                           │  │
│  │  ┌────────────────────────────────────────────────────┐  │  │
│  │  │  Future<void> main() async {                       │  │  │
│  │  │    WidgetsFlutterBinding.ensureInitialized();      │  │  │
│  │  │                                                     │  │  │
│  │  │    // Call Android native code                     │  │  │
│  │  │    String? flavor = await MethodChannel('flavor')  │  │  │
│  │  │                    .invokeMethod('getFlavor');     │  │  │
│  │  │                                                     │  │  │
│  │  │    // Initialize environment                       │  │  │
│  │  │    if (flavor == 'PROD') startPROD();             │  │  │
│  │  │    else if (flavor == 'UAT') startUAT();          │  │  │
│  │  │    else if (flavor == 'DEV') startDEV();          │  │  │
│  │  │    else startMOCK();                              │  │  │
│  │  │                                                     │  │  │
│  │  │    runApp(const MyApp());                          │  │  │
│  │  │  }                                                  │  │  │
│  │  └────────────────────────────────────────────────────┘  │  │
│  └──────────────────────────────────────────────────────────┘  │
│                              │                                  │
│                              ▼                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │              Method Channel Bridge                       │  │
│  │              Channel Name: "flavor"                      │  │
│  │              Method: "getFlavor"                         │  │
│  └──────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                               │
                               │ Platform Channel
                               │ (Async Communication)
                               ▼
┌─────────────────────────────────────────────────────────────────┐
│                    Android Native (Kotlin)                      │
│                                                                 │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │               MainActivity.kt                            │  │
│  │  ┌────────────────────────────────────────────────────┐  │  │
│  │  │  class MainActivity : FlutterFragmentActivity() {  │  │  │
│  │  │    override fun configureFlutterEngine(...) {      │  │  │
│  │  │      MethodChannel(..., "flavor")                  │  │  │
│  │  │        .setMethodCallHandler { call, result ->     │  │  │
│  │  │          if (call.method == "getFlavor") {         │  │  │
│  │  │            result.success(BuildConfig.FLAVOR)      │  │  │
│  │  │          }                                          │  │  │
│  │  │        }                                            │  │  │
│  │  │    }                                                │  │  │
│  │  │  }                                                  │  │  │
│  │  └────────────────────────────────────────────────────┘  │  │
│  └──────────────────────────────────────────────────────────┘  │
│                              │                                  │
│                              ▼                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │              BuildConfig.FLAVOR                          │  │
│  │         (Set by Gradle at build time)                    │  │
│  └──────────────────────────────────────────────────────────┘  │
│                              │                                  │
│                              ▼                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │            build.gradle.kts                              │  │
│  │  ┌────────────────────────────────────────────────────┐  │  │
│  │  │  productFlavors {                                  │  │  │
│  │  │    create("PROD") { ... }   // FLAVOR = "PROD"     │  │  │
│  │  │    create("UAT") { ... }    // FLAVOR = "UAT"      │  │  │
│  │  │    create("DEV") { ... }    // FLAVOR = "DEV"      │  │  │
│  │  │    create("MOCK") { ... }   // FLAVOR = "MOCK"     │  │  │
│  │  │  }                                                  │  │  │
│  │  └────────────────────────────────────────────────────┘  │  │
│  └──────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

---

## Environment Initialization Flow

```
┌─────────┐
│  Start  │
└────┬────┘
     │
     ▼
┌─────────────────────────────────┐
│  Flutter App Launches           │
│  (main.dart)                    │
└────┬────────────────────────────┘
     │
     ▼
┌─────────────────────────────────┐
│  Call Method Channel            │
│  MethodChannel('flavor')        │
│    .invokeMethod('getFlavor')   │
└────┬────────────────────────────┘
     │
     ▼
┌─────────────────────────────────┐
│  Android MainActivity           │
│  Receives Method Call           │
└────┬────────────────────────────┘
     │
     ▼
┌─────────────────────────────────┐
│  Returns BuildConfig.FLAVOR     │
│  (String: "PROD", "UAT", etc)   │
└────┬────────────────────────────┘
     │
     ▼
┌─────────────────────────────────┐
│  Flutter Receives Flavor String │
└────┬────────────────────────────┘
     │
     ▼
     ┌─────────────────────────┐
     │  if flavor == "PROD"    │───┐
     └─────────────────────────┘   │
                                    │
     ┌─────────────────────────┐   │
     │  else if flavor == "UAT"│───┤
     └─────────────────────────┘   │
                                    │
     ┌─────────────────────────┐   │
     │  else if flavor == "DEV"│───┤
     └─────────────────────────┘   │
                                    │
     ┌─────────────────────────┐   │
     │  else (MOCK default)    │───┤
     └─────────────────────────┘   │
                                    │
                                    ▼
               ┌────────────────────────────────────┐
               │  Call Corresponding Function:      │
               │  • startPROD()                     │
               │  • startUAT()                      │
               │  • startDEV()                      │
               │  • startMOCK()                     │
               └────────┬───────────────────────────┘
                        │
                        ▼
     ┌──────────────────────────────────────────┐
     │  Initialize AppConfig.getInstance()      │
     │  with environment-specific values:       │
     │  • appName                               │
     │  • flavorName                            │
     │  • apiBaseUrl                            │
     │  • useMock                               │
     └────┬─────────────────────────────────────┘
          │
          ▼
     ┌──────────────────────────────────────────┐
     │  AppConfig Singleton Created             │
     │  (Single instance for entire app)        │
     └────┬─────────────────────────────────────┘
          │
          ▼
     ┌──────────────────────────────────────────┐
     │  runApp(const MyApp())                   │
     │  App starts with configured environment  │
     └────┬─────────────────────────────────────┘
          │
          ▼
     ┌──────────────────────────────────────────┐
     │  Access config anywhere:                 │
     │  AppConfig.instance.flavorName           │
     │  AppConfig.instance.apiBaseUrl           │
     │  AppConfig.instance.useMock              │
     └──────────────────────────────────────────┘
```

---

## AppConfig Singleton Pattern

```
┌─────────────────────────────────────────────────────────────┐
│                      AppConfig                              │
│                    (Singleton Class)                        │
│                                                             │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  private static _instance                             │  │
│  │  ┌──────────────────────────────────────────┐        │  │
│  │  │  null initially                          │        │  │
│  │  │  ↓                                       │        │  │
│  │  │  First call to getInstance()            │        │  │
│  │  │  ↓                                       │        │  │
│  │  │  Create single AppConfig instance       │        │  │
│  │  │  ↓                                       │        │  │
│  │  │  Store in _instance                     │        │  │
│  │  │  ↓                                       │        │  │
│  │  │  Return _instance                       │        │  │
│  │  │  ↓                                       │        │  │
│  │  │  All future calls return same instance  │        │  │
│  │  └──────────────────────────────────────────┘        │  │
│  └───────────────────────────────────────────────────────┘  │
│                                                             │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Properties:                                          │  │
│  │  • String appName        "Voter Registration [DEV]"  │  │
│  │  • String flavorName     "DEV"                       │  │
│  │  • String apiBaseUrl     "https://api.dev.com"       │  │
│  │  • bool useMock          false                       │  │
│  └───────────────────────────────────────────────────────┘  │
│                                                             │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Access:                                              │  │
│  │  AppConfig.instance.flavorName  // "DEV"             │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

---

## Android Flavor Configuration

```
┌──────────────────────────────────────────────────────────────────┐
│                     build.gradle.kts                             │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  flavorDimensions += "environment"                               │
│                                                                  │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐  ┌────────────┐│
│  │   PROD     │  │    UAT     │  │    DEV     │  │   MOCK     ││
│  ├────────────┤  ├────────────┤  ├────────────┤  ├────────────┤│
│  │ App ID:    │  │ App ID:    │  │ App ID:    │  │ App ID:    ││
│  │ .training  │  │ .training  │  │ .training  │  │ .training  ││
│  │            │  │ .uat       │  │ .dev       │  │ .mock      ││
│  │            │  │            │  │            │  │            ││
│  │ Name:      │  │ Name:      │  │ Name:      │  │ Name:      ││
│  │ "Voter     │  │ "Voter     │  │ "Voter     │  │ "Voter     ││
│  │ Reg"       │  │ Reg [UAT]" │  │ Reg [DEV]" │  │ Reg [MOCK]"││
│  │            │  │            │  │            │  │            ││
│  │ Icon:      │  │ Icon:      │  │ Icon:      │  │ Icon:      ││
│  │ Default    │  │ Orange     │  │ Blue       │  │ Purple     ││
│  │ 🔵         │  │ 🟠         │  │ 🔵         │  │ 🟣         ││
│  └────────────┘  └────────────┘  └────────────┘  └────────────┘│
└──────────────────────────────────────────────────────────────────┘
                                 │
                                 ▼
┌──────────────────────────────────────────────────────────────────┐
│                    Build Process                                 │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  Command: flutter build apk --flavor DEV                         │
│                                                                  │
│  Gradle:                                                         │
│    1. Selects DEV product flavor                                 │
│    2. Sets BuildConfig.FLAVOR = "DEV"                            │
│    3. Uses DEV AndroidManifest.xml                               │
│    4. Uses DEV icon (blue tinted)                                │
│    5. Sets package ID: com.example.voter_registration_training.dev│
│    6. Builds APK with DEV configuration                          │
│                                                                  │
│  Result:                                                         │
│    build/app/outputs/flutter-apk/app-dev-release.apk            │
└──────────────────────────────────────────────────────────────────┘
```

---

## File Organization by Feature

```
Environment Configuration:
├── lib/app_config.dart          ←─ Singleton configuration class
├── lib/environments/prod.dart   ←─ Production config
├── lib/environments/uat.dart    ←─ UAT config
├── lib/environments/dev.dart    ←─ Development config
└── lib/environments/mock.dart   ←─ Mock/Local config

Main Entry:
└── lib/main.dart                ←─ Flavor detection & initialization

Android Native:
├── android/app/build.gradle.kts ←─ Product flavors definition
└── android/app/src/main/kotlin/
    └── MainActivity.kt          ←─ Method channel handler

Android Resources (per flavor):
├── android/app/src/PROD/
│   └── AndroidManifest.xml      ←─ PROD app label
├── android/app/src/UAT/
│   ├── AndroidManifest.xml      ←─ UAT app label + icon
│   └── res/drawable/
│       └── ic_launcher_env.xml  ←─ Orange tinted icon
├── android/app/src/DEV/
│   ├── AndroidManifest.xml      ←─ DEV app label + icon
│   └── res/drawable/
│       └── ic_launcher_env.xml  ←─ Blue tinted icon
└── android/app/src/MOCK/
    ├── AndroidManifest.xml      ←─ MOCK app label + icon
    └── res/drawable/
        └── ic_launcher_env.xml  ←─ Purple tinted icon

Documentation:
├── README.md                    ←─ Quick start
├── SETUP_GUIDE.md              ←─ Complete guide
├── CHECKLIST.md                ←─ Testing checklist
├── QUICK_REFERENCE.md          ←─ Command reference
├── PROJECT_SUMMARY.md          ←─ Project overview
└── ARCHITECTURE.md             ←─ This file
```

---

## Data Flow: From Build to Runtime

```
1. BUILD TIME (Gradle)
   ┌────────────────────────────────────┐
   │  flutter build apk --flavor DEV    │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  Gradle selects DEV product flavor │
   │  BuildConfig.FLAVOR = "DEV"        │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  Compiles app with DEV resources   │
   │  • DEV manifest                    │
   │  • Blue icon                       │
   │  • Package ID: .dev                │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  APK created with DEV config       │
   └────────────────────────────────────┘

2. RUNTIME (App Execution)
   ┌────────────────────────────────────┐
   │  App installed and launched        │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  main() calls Method Channel       │
   │  Request: "getFlavor"              │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  MainActivity receives request     │
   │  Response: BuildConfig.FLAVOR      │
   │            = "DEV"                 │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  Flutter receives "DEV"            │
   │  Calls startDEV()                  │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  AppConfig initialized with:       │
   │  • appName: "Voter Reg [DEV]"      │
   │  • flavorName: "DEV"               │
   │  • apiBaseUrl: "api.dev.com"       │
   │  • useMock: false                  │
   └───────────────┬────────────────────┘
                   │
                   ▼
   ┌────────────────────────────────────┐
   │  App runs with DEV configuration   │
   │  UI shows: Blue, "DEV", api.dev.com│
   └────────────────────────────────────┘
```

---

## Communication Pattern: Method Channel

```
FLUTTER (Dart)                      ANDROID (Kotlin)
     │                                    │
     │  MethodChannel('flavor')           │
     │        .invokeMethod('getFlavor')  │
     ├───────────────────────────────────>│
     │                                    │
     │                        MainActivity│
     │              Receives: call.method │
     │                                    │
     │                    if method ==    │
     │                      'getFlavor'   │
     │                         ↓          │
     │           Returns BuildConfig.FLAVOR│
     │<───────────────────────────────────┤
     │                                    │
  Receives                                │
  String: "DEV"                           │
     │                                    │
     ▼                                    │
startDEV()                                │
```

---

## Visual: Side-by-Side Installation

```
📱 Android Device - App Launcher
┌─────────────────────────────────────┐
│                                     │
│  🔵  Voter Registration        PROD│
│      com.example...training         │
│                                     │
│  🟠  Voter Registration [UAT]   UAT│
│      com.example...training.uat     │
│                                     │
│  🔵  Voter Registration [DEV]   DEV│
│      com.example...training.dev     │
│                                     │
│  🟣  Voter Registration [MOCK] MOCK│
│      com.example...training.mock    │
│                                     │
└─────────────────────────────────────┘

All 4 apps:
✅ Installed simultaneously
✅ Different package IDs
✅ Different names
✅ Different icons
✅ Separate data storage
✅ Can run at the same time
```

---

## Environment Comparison

```
                    PROD      UAT       DEV       MOCK
                    ────      ───       ───       ────
App Name           "Voter    "[UAT]"   "[DEV]"   "[MOCK]"
                    Reg"

API URL            api.      api.      api.      localhost:
                   prod.com  uat.com   dev.com   3000

Mock Mode          ❌ Off    ❌ Off    ❌ Off    ✅ On

App ID Suffix      (none)    .uat      .dev      .mock

Icon Color         🔵 Blue   🟠 Orange 🔵 Blue   🟣 Purple
                   (default) (tinted)  (tinted)  (tinted)

Use Case           Production Pre-prod Dev work  Local dev
                   Release   Testing   Testing   No backend
```

---

**This architecture provides:**
- ✅ Clean separation of environments
- ✅ Runtime configuration flexibility
- ✅ Type-safe singleton pattern
- ✅ Native integration via method channels
- ✅ Visual identification of environments
- ✅ Side-by-side testing capability
