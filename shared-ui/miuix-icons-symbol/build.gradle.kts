// 精简自 UI-Design-Specification 的 components/compose/miuix/miuix-icons-symbol：只保留 iOS 目标与必要依赖。
plugins {
    alias(libs.plugins.kotlinMultiplatform)
    alias(libs.plugins.composeCompiler)
    alias(libs.plugins.composeMultiplatform)
}

kotlin {
    iosArm64()
    iosSimulatorArm64()

    sourceSets {
        commonMain.dependencies {
            api(project(":miuix-core"))
            implementation(libs.compose.foundation)
        }
    }
}
