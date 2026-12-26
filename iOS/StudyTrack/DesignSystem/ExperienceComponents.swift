import SwiftUI
import StudyTrackCore

private struct StudySurfaceSchemeKey: EnvironmentKey { static let defaultValue: ColorScheme = .light }
extension EnvironmentValues {
    var studySurfaceScheme: ColorScheme {
        get { self[StudySurfaceSchemeKey.self] }
        set { self[StudySurfaceSchemeKey.self] = newValue }
    }
}

struct AppCanvas: View {
    @Environment(AppModel.self) private var model
    @Environment(\.colorScheme) private var scheme
    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Color(uiColor: .systemGroupedBackground)
                if let image = model.wallpaper {
                    Image(uiImage: image).resizable().scaledToFill()
                        .frame(width: proxy.size.width,height: proxy.size.height).clipped()
                    (scheme == .dark ? Color.black : Color.white).opacity(scheme == .dark ? 0.62 : 0.58)
                } else {
                    LinearGradient(colors: [model.accent.opacity(scheme == .dark ? 0.18 : 0.09),.clear],startPoint: .topLeading,endPoint: .center)
                }
            }
        }.ignoresSafeArea().allowsHitTesting(false).accessibilityHidden(true)
    }
}

struct StudyScroll<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        ScrollView {
            VStack(alignment: .leading,spacing: 22) { content }
                .frame(maxWidth: 800).padding(.horizontal,16).padding(.top,18).padding(.bottom,28)
                .frame(maxWidth: .infinity)
        }.background { AppCanvas() }.scrollDismissesKeyboard(.interactively)
            .scrollEdgeEffectStyle(.soft,for: .top)
            .environment(\.colorScheme,model.wallpaper == nil ? scheme : (model.wallpaperUsesLightText ? .dark : .light))
            .environment(\.studySurfaceScheme,scheme)
    }
    @Environment(AppModel.self) private var model
    @Environment(\.colorScheme) private var scheme
}

struct StudySurface: ViewModifier {
    @Environment(AppModel.self) private var model
    @Environment(\.accessibilityReduceTransparency) private var solid
    @Environment(\.studySurfaceScheme) private var surfaceScheme
    var emphasized: Bool
    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: 16,style: .continuous)
        content.padding(18).frame(maxWidth: .infinity,alignment: .leading)
            .background {
                if !solid && !emphasized && model.preferences.theme == "glass" {
                    shape.fill(Color(uiColor: .systemBackground).opacity(model.preferences.glassBacking))
                        .glassEffect((model.preferences.glassVariant == "clear" ? Glass.clear : Glass.regular).tint(model.accent.opacity(model.preferences.glassTint)),in: shape)
                } else {
                    shape.fill(Color(uiColor: .secondarySystemGroupedBackground))
                        .overlay { shape.fill(model.accent.opacity(emphasized ? 0.09 : 0)) }
                }
            }
            .overlay { shape.strokeBorder(.primary.opacity(0.12),lineWidth: 1) }
            .environment(\.colorScheme,surfaceScheme)
    }
}
extension View {
    func studySurface(emphasized: Bool = false) -> some View { modifier(StudySurface(emphasized: emphasized)) }
    func studyCanvas() -> some View {
        scrollContentBackground(.hidden)
            .listSectionSpacing(18)
            .background { AppCanvas() }
            .scrollDismissesKeyboard(.interactively)
            .scrollEdgeEffectStyle(.soft,for: .top)
    }
}

struct BrandMark: View {
    var size: CGFloat = 56
    var body: some View {
        Image("BrandMark").resizable().scaledToFit().frame(width: size,height: size)
            .clipShape(RoundedRectangle(cornerRadius: size*0.23,style: .continuous))
            .accessibilityHidden(true)
    }
}
struct AvatarView: View {
    @Environment(AppModel.self) private var model
    var size: CGFloat = 60
    var body: some View {
        ZStack {
            Circle().fill(model.accent.gradient)
            if let image = model.avatar { Image(uiImage: image).resizable().scaledToFill() }
            else { Text(String((model.currentUser?.name ?? "学").prefix(1))).font(.system(size: size*0.40,weight: .semibold,design: .rounded)).foregroundStyle(.white) }
        }.frame(width: size,height: size).clipShape(Circle())
            .overlay { Circle().strokeBorder(.white.opacity(0.35),lineWidth: 2) }.accessibilityHidden(true)
    }
}
struct SectionHeading: View {
    let title: String
    var detail: String? = nil
    @Environment(\.dynamicTypeSize) private var typeSize
    var body: some View {
        headingLayout {
            Text(title).font(.title3.bold()); Spacer()
            if let detail { Text(detail).font(.caption).foregroundStyle(Color.primary.opacity(0.78)) }
        }.accessibilityAddTraits(.isHeader)
    }
    var headingLayout: AnyLayout { typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(alignment: .leading,spacing: 6)) : AnyLayout(HStackLayout(alignment: .firstTextBaseline)) }
}
struct EmptyStudyView: View {
    let title: String
    let message: String
    let symbol: String
    let actionTitle: String
    let action: () -> Void
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: symbol).font(.system(size: 32,weight: .light)).foregroundStyle(.tint)
                .frame(width: 72,height: 72).background(.tint.opacity(0.10),in: RoundedRectangle(cornerRadius: 14))
            Text(title).font(.title3.bold())
            Text(message).font(.subheadline).foregroundStyle(Color.primary.opacity(0.78)).multilineTextAlignment(.center)
            Button(actionTitle,action: action).buttonStyle(StudyPrimaryButtonStyle()).controlSize(.large)
        }.frame(maxWidth: .infinity).padding(.vertical,24).studySurface()
    }
}
struct SubjectFilter: View {
    @Environment(AppModel.self) private var model
    @Binding var selection: String
    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 8) {
                chip("全部科目",id: "")
                ForEach(model.subjects) { chip($0.name,id: $0.id) }
            }.padding(.vertical,2)
        }.scrollIndicators(.hidden).accessibilityLabel("按科目筛选").sensoryFeedback(.selection,trigger: selection)
    }
    func chip(_ name: String,id: String) -> some View {
        Button { selection = id } label: {
            Text(name).font(.subheadline.weight(.medium)).padding(.horizontal,16).frame(minHeight: 44)
                .background(selection == id ? model.accent : Color(uiColor: .secondarySystemGroupedBackground),in: Capsule())
                .foregroundStyle(selection == id ? StudyPrimaryButtonStyle.foreground(for: model.accent) : Color.primary)
        }.buttonStyle(.plain).accessibilityAddTraits(selection == id ? [.isSelected] : [])
    }
}
struct SettingsRow: View {
    let title: String
    let subtitle: String
    let symbol: String
    var color: Color = .blue
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: symbol).font(.body.weight(.semibold)).foregroundStyle(color)
                .frame(width: 42,height: 42).background(color.opacity(0.12),in: RoundedRectangle(cornerRadius: 9))
            VStack(alignment: .leading,spacing: 4) {
                Text(title).font(.body.weight(.medium)).foregroundStyle(.primary)
                Text(subtitle).font(.caption).foregroundStyle(Color.primary.opacity(0.78))
            }
            Spacer(minLength: 4)
            Image(systemName: "chevron.right").font(.caption.weight(.semibold)).foregroundStyle(.tertiary)
        }.padding(.vertical,8).contentShape(Rectangle()).accessibilityElement(children: .combine)
    }
}

enum RecordIntent: String, Identifiable { case single, batch; var id: String { rawValue } }
private enum RecordRoute: String, Identifiable { case subject, single, batch; var id: String { rawValue } }
private struct RecordEntry: ViewModifier {
    @Environment(AppModel.self) private var model
    @Binding var intent: RecordIntent?
    @State private var route: RecordRoute?
    @State private var needsSubject = false
    @State private var created = false
    func body(content: Content) -> some View {
        content.onChange(of: intent) { _, value in
            guard let value else { return }
            if model.subjects.isEmpty { needsSubject = true }
            else { route = value == .batch ? .batch : .single }
        }
        .alert("先添加一个科目",isPresented: $needsSubject) {
            Button("添加科目") { created = false; route = .subject }
            Button("稍后再说",role: .cancel) { intent = nil }
        } message: { Text("给这条成绩一个归属。创建科目并设置满分后，会继续刚才的录入。") }
        .sheet(item: $route,onDismiss: {
            if created {
                created = false
                route = intent == .batch ? .batch : .single
            } else { intent = nil }
        }) { destination in
            if let scope = model.scope {
                switch destination {
                case .subject: SubjectEditorView(scope: scope,subject: nil,onSaved: { created = true })
                case .single: ExamEditorView(scope: scope,existing: nil)
                case .batch: BatchEditorView(scope: scope)
                }
            }
        }
    }
}
extension View {
    func recordEntry(_ intent: Binding<RecordIntent?>) -> some View { modifier(RecordEntry(intent: intent)) }
}
