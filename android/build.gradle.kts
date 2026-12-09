// Valeurs lues par les plugins « à l'ancienne » via rootProject.ext (safeExtGet) :
// agora_rtc_engine et iris_method_channel compilent sinon avec l'API 31, trop ancienne
// pour leurs dépendances AndroidX (erreur checkDebugAarMetadata).
extra["compileSdkVersion"] = 37
extra["targetSdkVersion"] = 36
extra["minSdkVersion"] = 24

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

// Même raison que « lint » dans app/build.gradle.kts : les tâches lintVital des plugins
// (stripe_android) tentent de résoudre play-services-tapandpay, introuvable publiquement.
subprojects {
    tasks.matching { it.name.startsWith("lintVital") }.configureEach {
        enabled = false
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
