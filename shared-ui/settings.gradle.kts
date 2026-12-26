// iOS 界面层的 Compose Multiplatform 构建：UI 设计规范的 Miuix 组件库（精简版，仅 iOS 目标）+ 业务 Compose 界面模块。
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
        maven { url = uri("https://maven.aliyun.com/repository/google") }
        maven { url = uri("https://maven.aliyun.com/repository/public") }
        maven { url = uri("https://maven.aliyun.com/repository/gradle-plugin") }
    }
}

dependencyResolutionManagement {
    repositories {
        google()
        mavenCentral()
        maven { url = uri("https://maven.aliyun.com/repository/google") }
        maven { url = uri("https://maven.aliyun.com/repository/public") }
    }
}

rootProject.name = "studytrack-shared-ui"

include(":miuix-core")
include(":miuix-material")
include(":miuix-squircle")
include(":miuix-icons-symbol")
include(":miuix-ui")
include(":miuix-preference")
include(":shared-ui")
