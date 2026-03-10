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
    afterEvaluate {
        // 1. Cek apakah subproject ini adalah modul Android Library (plugin Flutter)
        if (plugins.hasPlugin("com.android.library")) {

            // 2. Gunakan explicit cast ke LibraryExtension milik AGP
            extensions.configure<com.android.build.gradle.LibraryExtension>("android") {

                // 3. Inject namespace jika plugin lawas lupa mendefinisikannya
                if (namespace == null) {
                    namespace = project.group.toString()
                }
            }
        }
    }
}


subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
