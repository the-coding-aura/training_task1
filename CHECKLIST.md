# Day 01 Project Checklist

Use this checklist to verify your training project setup.

## ✅ Project Files Created

- [x] `lib/app_config.dart` - Singleton configuration class
- [x] `lib/main.dart` - Entry point with flavor detection
- [x] `lib/environments/prod.dart` - PROD configuration
- [x] `lib/environments/uat.dart` - UAT configuration
- [x] `lib/environments/dev.dart` - DEV configuration
- [x] `lib/environments/mock.dart` - MOCK configuration

## ✅ IDE configuration (VS Code / Cursor)

- [x] `.vscode/launch.json` - Run/Debug configs for **DEV**, **UAT**, **PROD**, and **MOCK** (`--flavor` + `lib/main.dart`)

> **Note:** Flutter uses **`launch.json`**, not `launchSettings.json` (the latter is for ASP.NET). Pick a configuration in **Run and Debug**, then press **F5**.

## ✅ Android Configuration

- [x] `android/app/build.gradle.kts` - Product flavors configured
- [x] `android/app/build.gradle.kts` - `buildFeatures { buildConfig = true }` (required on **Android Gradle Plugin 8+** so `BuildConfig.FLAVOR` exists for `MainActivity`)
- [x] `android/app/src/main/kotlin/.../MainActivity.kt` - Method channel handler
- [x] `android/app/src/PROD/AndroidManifest.xml` - PROD manifest
- [x] `android/app/src/UAT/AndroidManifest.xml` - UAT manifest
- [x] `android/app/src/DEV/AndroidManifest.xml` - DEV manifest
- [x] `android/app/src/MOCK/AndroidManifest.xml` - MOCK manifest
- [x] `android/app/src/UAT/res/drawable/ic_launcher_env.xml` - Orange icon
- [x] `android/app/src/DEV/res/drawable/ic_launcher_env.xml` - Blue icon
- [x] `android/app/src/MOCK/res/drawable/ic_launcher_env.xml` - Purple icon

## ✅ Documentation

- [x] `README.md` - Project overview
- [x] `SETUP_GUIDE.md` - Complete setup instructions
- [x] `CHECKLIST.md` - This file

## 🧪 Testing Tasks

### Task 1: Dependencies
- [ ] Run `flutter pub get` - should complete without errors
- [ ] Run `flutter doctor -v` - all checks should pass

### Task 1b: Run from VS Code or Cursor (optional)
- [ ] Open **Run and Debug** (`Ctrl+Shift+D` / `Cmd+Shift+D`)
- [ ] Select **MOCK** (or **DEV**) in the configuration dropdown
- [ ] Press **F5** — app should launch with the correct flavor (same as `flutter run --flavor <NAME>`)

### Task 2: Run MOCK Flavor
- [ ] Command: `flutter run --flavor MOCK`
- [ ] App launches successfully
- [ ] Screen shows "Voter Registration [MOCK]"
- [ ] Environment shows "MOCK"
- [ ] API URL shows "http://localhost:3000"
- [ ] Mock Mode shows "ENABLED"
- [ ] UI color is **Purple** (app bar & icon)
- [ ] Console prints "STARTED WITH FLAVOR MOCK"
- [ ] Console prints "APP CONFIGURED FOR: MOCK"

### Task 3: Run DEV Flavor
- [ ] Command: `flutter run --flavor DEV`
- [ ] App launches successfully
- [ ] Screen shows "Voter Registration [DEV]"
- [ ] Environment shows "DEV"
- [ ] API URL shows "https://api.dev.com"
- [ ] Mock Mode shows "DISABLED"
- [ ] UI color is **Light Blue** (app bar & icon)
- [ ] Console prints "STARTED WITH FLAVOR DEV"
- [ ] Console prints "APP CONFIGURED FOR: DEV"

### Task 4: Run UAT Flavor
- [ ] Command: `flutter run --flavor UAT`
- [ ] App launches successfully
- [ ] Screen shows "Voter Registration [UAT]"
- [ ] Environment shows "UAT"
- [ ] API URL shows "https://api.uat.com"
- [ ] Mock Mode shows "DISABLED"
- [ ] UI color is **Orange** (app bar & icon)
- [ ] Console prints "STARTED WITH FLAVOR UAT"
- [ ] Console prints "APP CONFIGURED FOR: UAT"

### Task 5: Run PROD Flavor
- [ ] Command: `flutter run --flavor PROD`
- [ ] App launches successfully
- [ ] Screen shows "Voter Registration"
- [ ] Environment shows "PROD"
- [ ] API URL shows "https://api.production.com"
- [ ] Mock Mode shows "DISABLED"
- [ ] UI color is **Blue** (app bar & icon)
- [ ] Console prints "STARTED WITH FLAVOR PROD"
- [ ] Console prints "APP CONFIGURED FOR: PROD"

### Task 6: Build APKs
- [ ] Build MOCK APK: `flutter build apk --flavor MOCK`
- [ ] Build DEV APK: `flutter build apk --flavor DEV`
- [ ] Build UAT APK: `flutter build apk --flavor UAT`
- [ ] Build PROD APK: `flutter build apk --flavor PROD`
- [ ] All APKs created in `build/app/outputs/flutter-apk/`
- [ ] APK files have correct names (app-mock-release.apk, etc.)

### Task 7: Side-by-Side Installation
- [ ] Install MOCK APK on device
- [ ] Install DEV APK on device
- [ ] Both apps appear in launcher
- [ ] Both apps have different names
- [ ] Both apps have different icons (colors)
- [ ] Both apps can run simultaneously
- [ ] Uninstall: `adb uninstall com.example.voter_registration_training.mock`
- [ ] Uninstall: `adb uninstall com.example.voter_registration_training.dev`

### Task 8: Code Analysis
- [ ] Run `flutter analyze` - no errors or warnings
- [ ] Code follows Flutter best practices
- [ ] No lint warnings

## 📝 Understanding Verification

### Question 1: Architecture
**Can you explain how the flavor is detected?**
- [ ] Understands Method Channel concept
- [ ] Knows Flutter calls Android native code
- [ ] Knows MainActivity returns `BuildConfig.FLAVOR` (Gradle must generate `BuildConfig`; on AGP 8+ that requires `buildFeatures { buildConfig = true }`)
- [ ] Knows main.dart receives flavor string
- [ ] Knows appropriate start<FLAVOR>() function is called

### Question 2: Configuration
**What is the purpose of AppConfig?**
- [ ] Singleton pattern for global config
- [ ] Holds environment-specific values
- [ ] Initialized once at app startup
- [ ] Accessible via AppConfig.instance

### Question 3: Android Flavors
**Why do we need Android product flavors?**
- [ ] Create multiple build variants
- [ ] Different app IDs (side-by-side install)
- [ ] Different app names
- [ ] Different resources (icons, strings)
- [ ] `BuildConfig.FLAVOR` is set by Gradle at compile time when BuildConfig generation is enabled

### Question 4: Method Channels
**How does Flutter communicate with Android?**
- [ ] Platform channels (MethodChannel)
- [ ] Flutter sends method call to Android
- [ ] Android processes and returns result
- [ ] Async communication (Futures)

## 🎯 Learning Outcomes

After completing this checklist, you should:
- [x] ✅ Know how to configure multiple environments
- [x] ✅ Understand Android product flavors
- [x] ✅ Understand platform channels
- [x] ✅ Know the singleton pattern
- [x] ✅ Can add new environments
- [x] ✅ Can build multi-variant apps

## 🔧 Troubleshooting Log

If you encountered issues, document them here:

**Issue 1:**
- Problem: _______________________________________________
- Solution: ______________________________________________
- Time Spent: ____________________________________________

**Issue 2:**
- Problem: _______________________________________________
- Solution: ______________________________________________
- Time Spent: ____________________________________________

**Issue 3:**
- Problem: _______________________________________________
- Solution: ______________________________________________
- Time Spent: ____________________________________________

## 📊 Time Tracking

- **Setup Time:** _______ minutes
- **First Run:** _______ minutes
- **Testing All Flavors:** _______ minutes
- **Documentation Review:** _______ minutes
- **Total Time:** _______ hours

## 💡 Key Learnings

Document your top 3 learnings from this project:

1. _____________________________________________________
2. _____________________________________________________
3. _____________________________________________________

## 📝 Questions for Review

Write down any questions you have:

1. _____________________________________________________
2. _____________________________________________________
3. _____________________________________________________

## 🎓 Completion Status

- [ ] All tests passed
- [ ] All questions answered correctly
- [ ] No errors in flutter doctor
- [ ] All 4 flavors run successfully
- [ ] Documentation fully understood
- [ ] Ready for Day 02

**Completion Date:** ______________  
**Instructor Signature:** ______________  
**Grade:** ☐ Excellent  ☐ Good  ☐ Needs Improvement

---

**Next Step:** Proceed to Day 02 - Theme and Color System

**Well Done! 🎉**
