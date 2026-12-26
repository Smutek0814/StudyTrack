package com.repea.studytrack.ui

import androidx.compose.runtime.mutableStateOf

/**
 * 业务层（Swift）推给 Compose 界面的只读快照。
 * 只用基础类型，避免 Kotlin/Swift 互操作时的集合与可空转换问题。
 */
data class StudySnapshot(
    val ready: Boolean,
    val busy: Boolean,
    val dark: Boolean,
    val error: String?,
    val notice: String?,
    val versionText: String,
    val licenseNames: String,
)

/** Compose 界面发回业务层的动作。kind 为动作名，id/text 按动作含义使用。 */
data class StudyAction(
    val kind: String,
    val id: String?,
)

/** 由 Swift 实现的动作处理器。 */
interface StudyActionHandler {
    fun handle(action: StudyAction)
}

/** Swift 持有的界面控制器：推快照、接动作。读取 [snapshot] 会订阅 Compose 状态。 */
class StudyUiController(private val handler: StudyActionHandler) {
    private val state = mutableStateOf(
        StudySnapshot(
            ready = false,
            busy = false,
            dark = false,
            error = null,
            notice = null,
            versionText = "",
            licenseNames = "",
        ),
    )

    val snapshot: StudySnapshot get() = state.value

    fun update(snapshot: StudySnapshot) {
        state.value = snapshot
    }

    fun dispatch(action: StudyAction) {
        handler.handle(action)
    }
}
