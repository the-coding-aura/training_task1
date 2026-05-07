plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.voter_registration_training"
    compileSdk = 34
    ndkVersion = "25.1.8937393"

    buildFeatures {
        buildConfig = true
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    flavorDimensions += "environment"
    productFlavors {
        create("PROD") {
            dimension = "environment"
            applicationIdSuffix = ""
            manifestPlaceholders["appName"] = "Voter Registration"
        }
        create("UAT") {
            dimension = "environment"
            applicationIdSuffix = ".uat"
            manifestPlaceholders["appName"] = "Voter Registration [UAT]"
        }
        create("DEV") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appName"] = "Voter Registration [DEV]"
        }
        create("MOCK") {
            dimension = "environment"
            applicationIdSuffix = ".mock"
            manifestPlaceholders["appName"] = "Voter Registration [MOCK]"
        }
    }

    defaultConfig {
        applicationId = "com.example.voter_registration_training"
        minSdk = flutter.minSdkVersion
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
