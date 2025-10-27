// ===========================================================
// android/settings.gradle.kts — Canal 7 Neuquén
// Optimizado para Flutter 3.24+, AGP 8.7+, Kotlin 1.9–2.x
// ===========================================================

pluginManagement {
    // 📦 Carga dinámica del SDK de Flutter desde local.properties
    val flutterSdkPath = run {
        val properties = java.util.Properties()
        file("local.properties").inputStream().use { properties.load(it) }
        val sdk = properties.getProperty("flutter.sdk")
        require(sdk != null) { "❌ flutter.sdk no está definido en local.properties" }
        sdk
    }

    // 🔗 Incluye herramientas de build de Flutter
    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

// ===========================================================
// 🔧 Plugins raíz (solo versiones, no se aplican aquí)
// ===========================================================
plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.9.1" apply false
    id("org.jetbrains.kotlin.android") version "2.2.0" apply false
}

// ===========================================================
// 🧩 Módulos incluidos en el proyecto
// ===========================================================
include(":app")

// ===========================================================
// ⚙️ Limpieza y consistencia global de Gradle
// ===========================================================
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.PREFER_PROJECT)
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
