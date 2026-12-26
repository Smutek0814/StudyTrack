package com.repea.studytrack.ui

import androidx.compose.ui.window.ComposeUIViewController
import platform.UIKit.UIViewController

/** 供 SwiftUI 宿主加载的入口：按 [screen] 选择已迁移到 Compose 的页面。 */
fun MainViewController(controller: StudyUiController, screen: String): UIViewController =
    ComposeUIViewController {
        when (screen) {
            "about" -> AboutScreen(controller)
            else -> AboutScreen(controller)
        }
    }
