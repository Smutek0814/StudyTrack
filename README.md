# 学迹 StudyTrack · iOS

给学生用的离线成绩册。按学期和科目记录考试，在 iPhone 上回看分数与排名变化。

[获取未签名 IPA](https://github.com/Smutek0814/StudyTrack/releases/latest) · [安装与首次使用](#安装与首次使用) · [备份与换机](#备份与换机) · [Android 版](https://github.com/Smutek0814/StudyTrack/tree/Android) · [问题反馈](https://github.com/Smutek0814/StudyTrack/issues)

<img src="docs/screenshots/platform-2026-10-24/ios-home.png" width="360" alt="iPhone 首页显示使用演示数据的最近成绩和添加成绩入口">

首页截图来自界面测试，成绩为演示数据。[查看成绩分析](docs/screenshots/ios-1.1/analysis.png) · [两端验证记录](docs/2026-10-24-platform-validation.md)

## 安装与首次使用

**iPhone，目标系统 iOS 26 或更新版本。发布包为未签名 IPA，需要重签。**

1. 在[发布页](https://github.com/Smutek0814/StudyTrack/releases/latest)的 **Assets** 中选择以 `-unsigned.ipa` 结尾的 ARM64 真机包。
2. 按 [iOS 签名说明](iOS/README.md#安装与签名)，使用有效证书和描述文件重签后安装到 iPhone。
3. 打开「学迹」，创建本机档案并选择学习阶段和学期。在「首页 → 添加成绩」按提示创建科目，录入一次考试的日期、分数和满分。
4. 返回首页检查「最近成绩」，再打开「成绩分析」选择该科目。积累多次记录后，可以比较趋势。

小组件与 iCloud 能力取决于实际签名所含权限。重签后的真机安装、小组件和真实 iCloud 跨设备传输待验证。

使用 Android 时请到 [Android 版](https://github.com/Smutek0814/StudyTrack/tree/Android) 获取安装指引。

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

使用 iCloud 时，在「数据与备份 → iCloud 云备份与恢复」选择文件夹。应用写入文件夹后，请在另一台设备确认文件已同步。停用时可选「解除此文件夹授权」。

## 开发与许可

[iOS 构建、签名与测试](iOS/README.md) · [Android 构建](docs/android-build.md) · [分支约定](docs/branches.md) · [备份格式](shared-spec/backup-v1.schema.json)

Android 使用 Kotlin 和 Jetpack Compose，iOS 使用 SwiftUI。报告问题时请附系统版本、操作步骤和脱敏截图。

项目采用 [MIT 许可证](LICENSE)。表格、数据库和归档依赖分别见 [Android 依赖](Android/app/build.gradle.kts)与 [Swift 包清单](iOS/Package.swift)。
