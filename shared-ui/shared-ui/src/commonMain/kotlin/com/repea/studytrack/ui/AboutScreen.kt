package com.repea.studytrack.ui

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import design.ui.DesignTheme
import top.yukonga.miuix.kmp.basic.BasicComponent
import top.yukonga.miuix.kmp.basic.Card
import top.yukonga.miuix.kmp.basic.SmallTitle
import top.yukonga.miuix.kmp.basic.Text
import top.yukonga.miuix.kmp.theme.MiuixTheme

private const val ProjectHome = "https://github.com/L1angK1NG/StudyTrack"

/**
 * 「关于与支持」页面内容（Compose + Miuix）。
 * 标题栏与返回由宿主 SwiftUI 导航栈提供，这里只负责内容区。
 */
@Composable
fun AboutScreen(controller: StudyUiController) {
    val snapshot = controller.snapshot
    val licenses = snapshot.licenseNames.split(',').map { it.trim() }.filter { it.isNotEmpty() }
    DesignTheme(dark = snapshot.dark) {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .verticalScroll(rememberScrollState())
                .padding(top = 8.dp, bottom = 24.dp),
        ) {
            Card(modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp)) {
                Text("学迹 StudyTrack", style = MiuixTheme.textStyles.headline1)
                Text(
                    snapshot.versionText,
                    style = MiuixTheme.textStyles.footnote1,
                    color = MiuixTheme.colorScheme.onSurfaceVariantSummary,
                )
                Text("离线成绩记录与分析 · 让每次努力都有迹可循", style = MiuixTheme.textStyles.body1)
            }

            SmallTitle("隐私")
            Card(modifier = Modifier.padding(horizontal = 12.dp)) {
                Text(
                    "成绩、用户档案、备注与壁纸默认保存在本机。主动使用 iCloud 备份后，完整备份会存入你的 iCloud Drive。" +
                        "应用不接入广告或分析服务。导出文件包含个人信息，完整备份默认未加密，请自行保管。",
                    style = MiuixTheme.textStyles.body1,
                )
            }

            SmallTitle("支持")
            Card(modifier = Modifier.padding(horizontal = 12.dp)) {
                Text(
                    "如需反馈问题，请附上应用版本和重现步骤，避免公开真实姓名与成绩。",
                    style = MiuixTheme.textStyles.body1,
                )
                BasicComponent(
                    title = "项目主页",
                    onClick = { controller.dispatch(StudyAction("open-url", ProjectHome)) },
                )
            }

            SmallTitle("开源组件")
            Card(modifier = Modifier.padding(horizontal = 12.dp)) {
                Text(
                    "GRDB.swift · MIT\nZIPFoundation · MIT\nSwift Crypto · Apache 2.0（仅跨平台测试）",
                    style = MiuixTheme.textStyles.body1,
                )
                Text(
                    "完整许可随源码的第三方许可目录提供。",
                    style = MiuixTheme.textStyles.footnote1,
                    color = MiuixTheme.colorScheme.onSurfaceVariantSummary,
                )
                licenses.forEach { name ->
                    BasicComponent(
                        title = name,
                        onClick = { controller.dispatch(StudyAction("open-license", name)) },
                    )
                }
            }
        }
    }
}
