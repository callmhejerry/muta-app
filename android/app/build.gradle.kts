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
    // compileSdk = 36
    // ndkVersion = "29.0.14033849"

    // compileOptions {
    //     isCoreLibraryDesugaringEnabled = true
    //     sourceCompatibility = JavaVersion.VERSION_11
    //     targetCompatibility = JavaVersion.VERSION_11
    // }

    // kotlinOptions {
    //     jvmTarget = JavaVersion.VERSION_11.toString()
    //     // languageVersion = "1.8"
    // }

    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.mutafit.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
    
    packagingOptions {
        jniLibs {
            excludes += setOf(
                "lib/armeabi-v7a/libagora_ai_denoise_extension.so",
                "lib/arm64-v8a/libagora_ai_denoise_extension.so",
                "lib/armeabi-v7a/libagora_spatial_audio_extension.so",
                "lib/arm64-v8a/libagora_spatial_audio_extension.so",
                "**/libagora_ai_noise_suppression_ll_extension.so",
                "**/libagora_ai_noise_suppression_extension.so",
                "**/libagora_ai_echo_cancellation_extension.so",
                "**/libagora_ai_echo_cancellation_ll_extension.so",
                "**/libagora_audio_beauty_extension.so",
                "**/libagora_clear_vision_extension.so",
                "**/libagora_content_inspect_extensio.so",
                "**/libagora_spatial_audio_extension.so",
                "**/libagora_segmentation_extension.so",
                "**/libagora_udrm3_extension.so",
                "**/libagora_drm_loader_extension.so",
                "**/libagora_face_detection_extension.so",
                "**/libagora_face_capture_extension.so",
                "**/libagora_screen_capture_extension.so",
                "**/libagora_video_quality_analyzer_extension.so",
                "**/libagora_video_av1_decoder_extension.so",
                "**/libagora_video_av1_encoder_extension.so",
                "**/libagora_video_decoder_extension.so",
                "**/libagora_video_encoder_extension.so"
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
            isMinifyEnabled = true      // enables R8
            isShrinkResources = true 
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"),
                    "proguard-rules.pro")
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
    implementation("com.squareup.okhttp3:okhttp:4.12.0")
}


flutter {
    source = "../.."
}
