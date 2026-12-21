<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/trend-dark.svg">
  <img src="docs/images/trend-light.svg" width="80%" alt="八次考试的示意折线，分数有起伏，整体逐渐上升">
</picture>

# 学迹 StudyTrack · iOS

**给学生用的离线成绩册，记录每次考试，比较不同学期的变化。**

![iOS 26+](https://img.shields.io/badge/iOS-26%2B-405CC7?style=flat-square) ![Build IPA unsigned](https://img.shields.io/badge/Build-IPA_unsigned-405CC7?style=flat-square) ![Excel XLSX](https://img.shields.io/badge/Excel-XLSX-405CC7?style=flat-square) [![License MIT](https://img.shields.io/badge/License-MIT-405CC7?style=flat-square)](LICENSE)

[**获取未签名 IPA**](https://github.com/Akiro0814/StudyTrack/releases/latest) · [安装](#安装) · [功能](#功能) · [隐私与备份](#隐私与备份) · [Android 版](https://github.com/Akiro0814/StudyTrack/tree/Android) · [问题反馈](https://github.com/Akiro0814/StudyTrack/issues)

</div>

## 安装

在 [发布页](https://github.com/Akiro0814/StudyTrack/releases/latest) 展开 **Assets**，按设备选择安装包。标有 **Source code** 的压缩包只包含源码。

| | |
|---|---|
| **iPhone** | iOS 26 及以上。下载 `-unsigned.ipa` 后需使用有效证书及描述文件签名才能安装。详见 [iOS 签名说明](iOS/README.md)。 |
| **Android** | Android 10 及以上。下载文件名以 `-debug.apk` 结尾的调试包，在手机上打开并按系统提示安装。 |
| **首次使用** | 创建本机档案，选择学习阶段和学期，添加科目后，在 **首页 → 添加成绩** 录入第一次考试。 |

> [!IMPORTANT]
> iPhone 上的 iCloud 和小组件依赖签名所含的权限。重签后的真机小组件和跨设备云传输仍待验证。

## 界面预览

<p align="center">
  <img src="docs/screenshots/platform-2026-10-24/ios-home.png" width="28%" alt="iPhone 首页展示最近成绩、等级和添加成绩按钮">
  <img src="docs/screenshots/platform-2026-10-24/android-xlsx.png" width="28%" alt="Android 导入预览列出有效行数、错误行数和待确认的数学成绩">
  <img src="docs/screenshots/platform-2026-10-24/android-home.png" width="28%" alt="Android 首页显示最近一次数学成绩和本学期统计">
</p>

画面来自两端的界面测试，成绩为演示数据。更多界面见 [小屏深色录入](docs/screenshots/platform-2026-10-24/android-small-dark-keyboard.png) 和 [测试记录](docs/2026-10-24-platform-validation.md)。

## 功能

| 想做什么 | 从哪里开始 | 能看到什么 |
|---|---|---|
| [记一次考试](#记录考试) | 首页 | 分数、满分、考试日期和排名 |
| [整理多门课](#记录考试) | 科目 | 各科记录与本学期表现 |
| [比较两次考试](#查看趋势) | 成绩分析 | 分数和排名随时间的变化 |
| [回顾整个学习阶段](#查看趋势) | 成绩分析 | 跨学期的科目表现 |
| [分开保存多份成绩](#记录考试) | 设置 | 每个本机用户独立的档案 |
| [导入已有表格](#导入与导出) | 数据与备份 | 待导入的记录和有问题的行 |
| [导出本学期成绩](#导入与导出) | 数据与备份 | 可在 Excel 中查看的表格 |
| [换手机](#隐私与备份) | 数据与备份 | 所有用户、学期、成绩和外观设置 |

### 记录考试

在 **首页 → 添加成绩** 录入单科成绩。拿到整张成绩单时，可以批量录入多科，再补充考试类型、排名和反思。多人共用一台设备时，先在 **设置** 中切换档案，再核对当前学期。

### 查看趋势

打开 **成绩分析**，选中一门课查看分数曲线。如果成绩提高但排名下降，可以切换到排名趋势，对照同一次考试。比较多科时选择满分相同的科目，跨学期回顾时把范围切到整个学习阶段。

### 导入与导出

进入 **设置 → 数据与备份**。第一次整理旧成绩时，先导出当前学期的 `.xlsx` 作为列格式参考，再选择要导入的表格。预览中出现错误行时，按行号核对原表，确认有效记录后再导入。

## 隐私与备份

无需注册即可在本机记录和分析成绩。通过系统文件选择器导出时，选择本机目录即可保留在设备上。选择云盘目录后，文件由相应的云服务传输。

iPhone 可在 **设置 → 数据与备份 → iCloud 云备份与恢复** 中选择文件夹。停止使用自选目录时，点 **解除此文件夹授权**。写入文件夹后，请在另一台设备确认文件已同步。

> [!WARNING]
> 完整备份没有加密，包含所有本机用户的成绩、头像和壁纸。恢复会替换目标设备的全部数据。请先备份目标设备，再核对恢复预览中的用户、学期和记录数。

**从 Android 换到 iPhone，能保留以前的成绩吗？**<br>
可以。在旧设备导出 `.studytrackbackup`，将文件传到新设备后，在 **数据与备份** 中选择完整恢复。仅需分享一个学期的成绩时，用 Excel 导出即可。

## 参与开发

Android 端使用 Kotlin 和 Jetpack Compose，iOS 端使用 SwiftUI。请按 [分支约定](docs/branches.md) 选择开发入口，参考 [Android 构建](docs/android-build.md)、[iOS 构建与测试](iOS/README.md) 和 [备份格式](shared-spec/backup-v1.schema.json)。
提交 [问题反馈](https://github.com/Akiro0814/StudyTrack/issues) 时请附上系统版本、操作步骤和已遮盖个人信息的截图。

## 致谢与许可

感谢 [Apache POI](https://poi.apache.org/) 提供 Android 表格读写支持，以及 [GRDB.swift](https://github.com/groue/GRDB.swift) 和 [ZIPFoundation](https://github.com/weichsel/ZIPFoundation) 提供 iOS 数据库与归档支持。依赖版本见 [Android 配置](Android/app/build.gradle.kts) 与 [Swift 包清单](iOS/Package.swift)。

学迹采用 [MIT 许可证](LICENSE)。第三方依赖和素材仍适用各自的许可条款。
