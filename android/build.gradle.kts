// ======================
// android/build.gradle.kts
// ======================

buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath("com.android.tools.build:gradle:8.5.2")
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:2.2.0")
    }
}


allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// 📦 Reorganiza la carpeta build fuera de /android (mejor limpieza de cache)
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.set(newBuildDir)

// 🧱 Ajuste por módulo (app, plugins, etc.)
subprojects {
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.set(newSubprojectBuildDir)

    // 🔒 Evita errores de shrinkResources o R8 en compilación
    pluginManager.withPlugin("com.android.application") {
        extensions.configure<com.android.build.gradle.internal.dsl.BaseAppModuleExtension>("android") {
            buildTypes.configureEach {
                isShrinkResources = false
                isMinifyEnabled = false
            }
        }
    }
}

// 🧹 Limpieza total del proyecto
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
