// 业务 Compose 界面模块：iOS framework 供 SwiftUI 宿主加载。
plugins {
    alias(libs.plugins.kotlinMultiplatform)
    alias(libs.plugins.composeCompiler)
    alias(libs.plugins.composeMultiplatform)
}

kotlin {
    listOf(iosArm64(), iosSimulatorArm64()).forEach { target ->
        target.binaries.framework {
            baseName = "StudyTrackUI"
            isStatic = true
        }
    }

    sourceSets {
        commonMain.dependencies {
            api(project(":miuix-ui"))
            api(project(":miuix-preference"))
            implementation(libs.compose.foundation)
            implementation(libs.compose.ui)
        }
    }
}
