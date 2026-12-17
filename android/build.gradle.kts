allprojects {
    repositories {
        google()
        mavenCentral() // التعديل هنا: اتصلحت لـ mavenCentral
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

    if (project.path != ":app") {
        project.evaluationDependsOn(":app")
    }
    
    // الحل الجذري لمشكلة Isar و lStar
    configurations.all {
        resolutionStrategy {
            force("androidx.core:core-ktx:1.16.0")
            force("androidx.core:core:1.16.0")
        }
    }

    plugins.withId("com.android.library") {
        extensions.configure<com.android.build.gradle.LibraryExtension> {
            compileSdk = 34
        }
    }

    plugins.withId("com.android.application") {
        extensions.configure<com.android.build.gradle.BaseExtension> {
            compileSdkVersion(34)
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}