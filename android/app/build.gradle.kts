plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.mutafit.app"
    compileSdk = 36
    ndkVersion = "29.0.14033849"

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.mutafit.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
    packagingOptions {
        jniLibs {
            excludes += setOf(
                "lib/armeabi-v7a/libagora_ai_denoise_extension.so",
                "lib/arm64-v8a/libagora_ai_denoise_extension.so",
                "lib/armeabi-v7a/libagora_spatial_audio_extension.so",
                "lib/arm64-v8a/libagora_spatial_audio_extension.so"
            )
        }
    }
    
    flavorDimensions += "default"

    productFlavors {
        create("dev"){
            dimension = "default"
            applicationIdSuffix = ".dev"
            resValue(
                type = "string",
                name = "app_name",
                value = "Muta Fit(dev)")
        }

        create("prod"){
            dimension = "default"
            applicationIdSuffix = ".prod"
            resValue(
                type = "string",
                name = "app_name",
                value = "Muta Fit")
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}


flutter {
    source = "../.."
}
