buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // تحديد النسخة المتوافقة مع باقي المشروع
        classpath("com.google.gms:google-services:4.3.15") // تأكد من أن النسخة هي نفسها
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
