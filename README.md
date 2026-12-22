# 学迹 StudyTrack · Android

给学生用的离线成绩册。按学期和科目记录考试，在 Android 手机 上回看分数与排名变化。

[下载调试版 APK](https://github.com/Smutek0814/StudyTrack/releases/latest) · [安装与首次使用](#安装与首次使用) · [备份与换机](#备份与换机) · [iOS 版](https://github.com/Smutek0814/StudyTrack/tree/iOS) · [问题反馈](https://github.com/Smutek0814/StudyTrack/issues)

<img src="docs/screenshots/platform-2026-10-24/android-home.png" width="360" alt="Android 首页显示使用演示数据的最近成绩和添加成绩入口">

首页截图来自界面测试，成绩为演示数据。[查看 Excel 导入预览](docs/screenshots/platform-2026-10-24/android-xlsx.png) · [两端验证记录](docs/2026-10-24-platform-validation.md)

## 安装与首次使用

**Android 10 或更新版本。发布页提供供试用的调试版 APK。**

1. 在[发布页](https://github.com/Smutek0814/StudyTrack/releases/latest)的 **Assets** 中选择以 `-debug.apk` 结尾的附件。
2. 在 Android 设备上打开文件并按系统提示安装。若系统要求允许当前来源安装应用，请核对下载来源后按提示操作。
3. 打开「学迹」，创建本机档案并选择学习阶段和学期。在「首页 → 添加成绩」按提示创建科目，录入一次考试的日期、分数和满分。
4. 返回首页检查「最近成绩」，再打开「成绩分析」选择该科目。积累多次记录后，可以比较趋势。

现有验证记录覆盖 Android 10 模拟器。若原有安装使用不同签名，请先导出完整备份，再处理升级或重装。

使用 iPhone 时请到 [iOS 版](https://github.com/Smutek0814/StudyTrack/tree/iOS) 查看系统要求和重签步骤。

## 记录与分析

- **录入成绩**。在首页添加单科记录或批量录入多科，可补充考试类型、排名和反思。共用一台设备时，在「设置」切换档案后确认当前学期。
- **回顾变化**。在「成绩分析」查看成绩或排名，切到整个学习阶段可以跨学期回顾。比较多科时选择满分相同的科目。
- **交换 Excel**。打开「设置 → 数据与备份」。可先导出本学期的 `.xlsx` 作格式参考，再导入旧表格。预览会标出错误行，核对后再确认导入。

## 备份与换机

记录和分析无需注册，成绩保存在本机。在「设置 → 数据与备份」中导出 `.studytrackbackup`，可以在 Android 和 iPhone 间迁移。选本机目录时文件留在设备上，选云盘目录时由相应服务传输。

1. 在原设备导出完整备份，再把文件传到新设备。
2. 如果新设备已有数据，先在新设备导出备份。
3. 在新设备打开「数据与备份」，选择完整恢复，核对预览中的档案、学期和记录数后再确认。

> [!WARNING]
> 完整备份未加密，包含全部本机档案的成绩、头像和壁纸。恢复会替换目标设备的全部数据。

## 开发与许可

[Android 构建与测试](docs/android-build.md) · [iOS 构建与签名](iOS/README.md) · [分支约定](docs/branches.md) · [备份格式](shared-spec/backup-v1.schema.json)

Android 使用 Kotlin 和 Jetpack Compose，iOS 使用 SwiftUI。报告问题时请附系统版本、操作步骤和脱敏截图。

项目采用 [MIT 许可证](LICENSE)。表格、数据库和归档依赖分别见 [Android 依赖](Android/app/build.gradle.kts)与 [Swift 包清单](iOS/Package.swift)。
