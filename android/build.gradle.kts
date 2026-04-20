 buildscript {
    repositories {
        google()
        mavenCentral()
    }
    
    dependencies {
        classpath("com.android.tools.build:gradle:8.3.2")
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:1.9.22")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Standard Flutter build directory configuration
val parentBuildDir = File(rootDir, "../build")
rootProject.layout.buildDirectory.set(parentBuildDir)

subprojects {
    val subBuildDir = File(parentBuildDir, project.name)
    project.layout.buildDirectory.set(subBuildDir)
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}