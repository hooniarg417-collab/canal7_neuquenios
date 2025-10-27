plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // ⚙️ Debe ir después de los anteriores
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.canal7neuquen.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    defaultConfig {
        applicationId = "com.canal7neuquen.app"
        minSdk = maxOf(23, flutter.minSdkVersion) // 🔒 garantiza compatibilidad moderna
        targetSdk = 34
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // Permite reproducir audio en segundo plano correctamente
        vectorDrawables.useSupportLibrary = true
    }

    buildTypes {
        getByName("debug") {
            isMinifyEnabled = false
            isShrinkResources = false
            isDebuggable = true
            applicationIdSuffix = ".debug"
        }

        getByName("release") {
            // 🔑 Firma temporal hasta que tengas clave oficial
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
            isShrinkResources = false
            isDebuggable = false

            // 🔒 Optimización futura
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    packaging {
        resources {
            // Evita errores por duplicados en librerías externas
            excludes += setOf(
                "META-INF/DEPENDENCIES",
                "META-INF/LICENSE",
                "META-INF/LICENSE.txt",
                "META-INF/license.txt",
                "META-INF/NOTICE",
                "META-INF/NOTICE.txt",
                "META-INF/ASL2.0",
                "META-INF/*.kotlin_module"
            )
        }
    }

    buildFeatures {
        // 🔊 Evita conflictos con AudioService / ForegroundService
        buildConfig = true
    }

    lint {
        abortOnError = false
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib-jdk8")
    // 🔺 Necesario para soportar APIs de Java 8+ (desugaring)
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // 🔔 Compatibilidad con notificaciones locales modernas
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.lifecycle:lifecycle-runtime-ktx:2.8.3")

    // 📦 Soporte multimedia (necesario para audio_service en Android 13/14)
    implementation("androidx.media:media:1.7.0")
}
