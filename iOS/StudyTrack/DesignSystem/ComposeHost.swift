import SwiftUI
import UIKit
import StudyTrackUI

/// 业务层与 Compose 界面层的桥：Swift 推快照，Compose 发动作。
@MainActor
final class StudyUiBridge: StudyActionHandler {
    var onAction: ((StudyAction) -> Void)?

    nonisolated func handle(action: StudyAction) {
        MainActor.assumeIsolated { self.onAction?(action) }
    }
}

/// 承载 Compose 页面的宿主视图。
struct ComposeHostView: UIViewControllerRepresentable {
    let controller: StudyUiController
    let screen: String

    func makeUIViewController(context: Context) -> UIViewController {
        MainViewControllerKt.MainViewController(controller: controller, screen: screen)
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

/// 「关于与支持」页面：内容区由 Compose（Miuix）实现，导航与许可正文仍由宿主提供。
struct AboutView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.colorScheme) private var scheme
    @State private var controller: StudyUiController?
    @State private var bridge: StudyUiBridge?
    @State private var licenseName: String?

    private static let licenseNames = ["GRDB", "ZIPFoundation"]

    var body: some View {
        Group {
            if let controller {
                ComposeHostView(controller: controller, screen: "about")
            } else {
                ProgressView().frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .studyCanvas()
        .navigationTitle("关于与支持")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(item: $licenseName) { name in
            ScrollView {
                Text(licenseText(name)).font(.footnote).textSelection(.enabled).padding()
            }.navigationTitle(name)
        }
        .onAppear {
            prepare()
            push()
        }
        .onChange(of: scheme) { _, _ in push() }
        .onChange(of: model.preferences.displayMode) { _, _ in push() }
    }

    private func prepare() {
        guard controller == nil else { return }
        let bridge = StudyUiBridge()
        bridge.onAction = { action in handle(action) }
        self.bridge = bridge
        controller = StudyUiController(handler: bridge)
    }

    private func push() {
        guard let controller else { return }
        let mode = model.preferences.displayMode
        let dark = mode == "dark" || (mode != "light" && scheme == .dark)
        controller.update(
            snapshot: StudySnapshot(
                ready: model.ready,
                busy: model.busy,
                dark: dark,
                error: model.error,
                notice: model.notice,
                versionText: AppVersion.text,
                licenseNames: Self.licenseNames.joined(separator: ",")
            )
        )
    }

    private func handle(_ action: StudyAction) {
        switch action.kind {
        case "open-url":
            if let text = action.id, let url = URL(string: text) { UIApplication.shared.open(url) }
        case "open-license":
            licenseName = action.id
        default:
            break
        }
    }

    private func licenseText(_ name: String) -> String {
        guard let url = Bundle.main.url(forResource: name, withExtension: "txt", subdirectory: "Licenses")
            ?? Bundle.main.url(forResource: name, withExtension: "txt"),
            let text = try? String(contentsOf: url, encoding: .utf8)
        else { return "许可文件未能读取，请查阅项目源码中的 Resources/Licenses。" }
        return text
    }
}
