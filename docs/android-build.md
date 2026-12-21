# Android 本地构建

完整克隆仓库，用 Android Studio 打开 `Android/`。使用 JDK 21，在 SDK 管理器中安装 Android SDK Platform 37.0。首次同步时让 Android Studio 配置本机 SDK 路径。

从仓库根目录开始，以下命令依次运行单元测试、静态检查和调试版打包。

## Windows

```powershell
Set-Location Android
.\gradlew.bat :app:testDebugUnitTest :app:lintDebug :app:assembleDebug
```

## macOS 与 Linux

```bash
cd Android
./gradlew :app:testDebugUnitTest :app:lintDebug :app:assembleDebug
```

调试包位于 `Android/app/build/outputs/apk/debug/`。发布构建使用 `:app:assembleRelease`，产物在 `Android/app/build/outputs/apk/release/`，分发前需签名。

Android 测试读取 [iOS 互通样例](../iOS/StudyTrackTests/Fixtures/)。若只复制 Android 子目录，会缺少这些文件。自动化环境见 [Android Verification](../.github/workflows/android-migration.yml)。
