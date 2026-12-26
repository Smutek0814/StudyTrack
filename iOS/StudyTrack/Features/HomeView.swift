import SwiftUI
import StudyTrackCore

struct HomeView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var recording: RecordIntent?
    @State private var editing: Exam?
    var body: some View {
        StudyScroll {
            identityLayout {
                NavigationLink { ProfileAppearanceView() } label: { AvatarView(size: 64) }
                    .buttonStyle(.plain).accessibilityLabel("编辑头像与个人资料").accessibilityIdentifier("home.avatar")
                VStack(alignment: .leading,spacing: 6) {
                    if !typeSize.isAccessibilitySize { Text("学习概览").font(.subheadline).foregroundStyle(Color.primary.opacity(0.78)) }
                    Text(model.currentUser?.name ?? "同学").font(.largeTitle.bold()).lineLimit(2)
                }
                if !typeSize.isAccessibilitySize { Spacer(minLength: 0) }
            }.padding(.vertical,8)
            VStack(alignment: .leading,spacing: 20) {
                informationLayout {
                    Label("当前学期",systemImage: "calendar").font(.caption.weight(.semibold)).foregroundStyle(Color.primary.opacity(0.78))
                    if !typeSize.isAccessibilitySize { Spacer() }
                    NavigationLink { SemestersView() } label: {
                        HStack(spacing: 4) { Text(model.currentSemester?.name ?? "学期"); Image(systemName: "chevron.down").font(.caption2) }.font(.caption.weight(.medium))
                    }.foregroundStyle(.primary).accessibilityLabel("切换学期，\(model.currentSemester?.name ?? "")")
                }
                if let latest = model.home.rows.first, let subject = model.subjects.first(where: { $0.id == latest.subjectID }) {
                    Button { editing = latest } label: {
                        HStack(alignment: .center,spacing: 16) {
                            VStack(alignment: .leading,spacing: 4) {
                                Text("最近一次 · \(subject.name)").font(.subheadline).foregroundStyle(Color.primary.opacity(0.78))
                                scoreLayout {
                                    Text(Score.text(latest.score)).font(.system(.largeTitle,design: .rounded,weight: .bold)).contentTransition(.numericText())
                                    Text("/ \(Score.text(subject.fullScore))").font(.subheadline).foregroundStyle(Color.primary.opacity(0.78))
                                }
                                Text("\(latest.name.isEmpty ? latest.type.label : latest.name) · \(latest.date.description)").font(.caption).foregroundStyle(Color.primary.opacity(0.78))
                            }
                            Spacer(minLength: 0)
                            if !typeSize.isAccessibilitySize { ZStack {
                                Circle().stroke(model.accent.opacity(0.12),lineWidth: 7)
                                Circle().trim(from: 0,to: min(1,Double(latest.score)/Double(max(1,subject.fullScore))))
                                    .stroke(model.accent.gradient,style: StrokeStyle(lineWidth: 7,lineCap: .round)).rotationEffect(.degrees(-90))
                                Text(Grade.classify(score: latest.score,full: subject.fullScore).rawValue).font(.title2.weight(.semibold))
                            }.frame(width: 64,height: 64).accessibilityHidden(true) }
                        }.foregroundStyle(.primary).contentShape(Rectangle())
                    }.buttonStyle(.plain)
                } else {
                    Text("暂无成绩").font(.system(.title,design: .rounded,weight: .bold)).fixedSize(horizontal: false,vertical: true)
                    Text("添加考试成绩后，可在这里查看最近一次记录。").font(.subheadline).foregroundStyle(Color.primary.opacity(0.78))
                }
                Button { recording = .single } label: {
                    Label("添加成绩",systemImage: "plus").font(.headline).frame(maxWidth: .infinity).padding(.vertical,6)
                }.buttonStyle(StudyPrimaryButtonStyle()).controlSize(.large).buttonBorderShape(.capsule).accessibilityIdentifier("home.add")
                Button { recording = .batch } label: {
                    Label("批量录入",systemImage: "square.stack.3d.up").font(.subheadline).frame(maxWidth: .infinity,minHeight: 44)
                }
            }.studySurface(emphasized: true)
            VStack(alignment: .leading,spacing: 16) {
                SectionHeading(title: "本学期",detail: "\(model.subjects.count) 科 · \(model.home.total) 次记录")
                ForEach(model.homeAnalysis.groups) { group in
                    VStack(alignment: .leading,spacing: 14) {
                        SectionHeading(title: group.subject.name,detail: "满分 \(Score.text(group.subject.fullScore))")
                        if group.summary.count == 0 { Text("暂无记录").font(.subheadline).foregroundStyle(Color.primary.opacity(0.78)) }
                        else { SummaryView(summary: group.summary) }
                    }.studySurface()
                }
            }
            VStack(alignment: .leading,spacing: 16) {
                SectionHeading(title: "最近成绩")
                if model.home.rows.isEmpty {
                    Text("暂无成绩记录").font(.subheadline).foregroundStyle(Color.primary.opacity(0.78)).studySurface()
                } else {
                    VStack(spacing: 0) {
                        ForEach(Array(model.home.rows.enumerated()),id: \.element.id) { index,exam in
                            if index > 0 { Divider().padding(.vertical,12) }
                            SwipeDeleteRow(action: { Task { await model.deleteRecord(exam) } },onTap: { editing = exam }) {
                                ExamRowView(exam: exam,subjects: model.subjects).foregroundStyle(.primary)
                            }
                        }
                    }.studySurface()
                }
            }
        }.navigationTitle("学迹").navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { NavigationLink { SettingsView() } label: { Image(systemName: "slider.horizontal.3") }.accessibilityLabel("设置") } }
            .refreshable { do { try await model.reload() } catch { model.error = model.friendly(error) } }
            .recordEntry($recording)
            .sensoryFeedback(.success,trigger: model.home.total)
            .sheet(item: $editing) { exam in if let scope = model.scope { ExamEditorView(scope: scope,existing: exam) } }
    }
    var identityLayout: AnyLayout { typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(alignment: .leading,spacing: 12)) : AnyLayout(HStackLayout(spacing: 16)) }
    var informationLayout: AnyLayout { typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(alignment: .leading,spacing: 12)) : AnyLayout(HStackLayout()) }
    var scoreLayout: AnyLayout { typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(alignment: .leading,spacing: 6)) : AnyLayout(HStackLayout(alignment: .firstTextBaseline,spacing: 6)) }
}
