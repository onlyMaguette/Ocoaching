pluginManagement {
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    // AGP 9.1.1 : minimum exigé par flutter_local_notifications 23 (compileSdk 37).
    id("com.android.application") version "9.1.1" apply false
    // Kotlin 2.4.10 : doit correspondre au plugin Compose embarqué par flutter_stripe 14.
    id("org.jetbrains.kotlin.android") version "2.4.10" apply false
    // Firebase (google-services.json)
    id("com.google.gms.google-services") version "4.4.4" apply false
}

include(":app")
