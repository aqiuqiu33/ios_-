import SwiftData
import SwiftUI

struct TagFormView: View {
    enum Mode {
        case create
        case edit(Tag)
    }

    let mode: Mode
    let onSave: (Tag) -> Void

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query private var tags: [Tag]

    @State private var name: String
    @State private var colorKey: String
    @State private var icon: String

    init(mode: Mode, onSave: @escaping (Tag) -> Void) {
        self.mode = mode
        self.onSave = onSave
        switch mode {
        case .create:
            _name = State(initialValue: "")
            _colorKey = State(initialValue: AssetColor.blue.rawValue)
            _icon = State(initialValue: "cpu")
        case .edit(let tag):
            _name = State(initialValue: tag.name)
            _colorKey = State(initialValue: tag.colorKey)
            _icon = State(initialValue: tag.icon)
        }
    }

    private var color: Color {
        AssetColor(rawValue: colorKey)?.color ?? AssetColor.gray.color
    }

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var isDuplicateName: Bool {
        guard !trimmedName.isEmpty else { return false }
        switch mode {
        case .create:
            return tags.contains { $0.name == trimmedName }
        case .edit(let current):
            return tags.contains { $0.name == trimmedName && $0 != current }
        }
    }

    private var canSave: Bool {
        !trimmedName.isEmpty && !isDuplicateName
    }

    var body: some View {
        Form {
            Section("名称") {
                TextField("如：数码", text: $name)
                if isDuplicateName {
                    Text("已经有同名分类了，换一个名字")
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
            }

            Section("颜色") {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 12) {
                    ForEach(AssetColor.allCases) { option in
                        Button {
                            colorKey = option.rawValue
                        } label: {
                            Circle()
                                .fill(option.color)
                                .frame(width: 34, height: 34)
                                .overlay {
                                    if option.rawValue == colorKey {
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 12, weight: .bold))
                                            .foregroundStyle(.white)
                                    }
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Section("图标") {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 6), spacing: 12) {
                    ForEach(AssetIcon.all, id: \.self) { symbol in
                        Button {
                            icon = symbol
                        } label: {
                            Image(systemName: symbol)
                                .font(.system(size: 17))
                                .foregroundStyle(icon == symbol ? .white : color)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(
                                    icon == symbol ? color : color.opacity(0.14),
                                    in: RoundedRectangle(cornerRadius: 10, style: .continuous)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Section("预览") {
                HStack {
                    Spacer()
                    CategoryChip(name: trimmedName.isEmpty ? "分类名" : trimmedName, color: color, icon: icon)
                    Spacer()
                }
            }

            Section {
                PrimaryButton(title: "保存", isEnabled: canSave) { save() }
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
            }
        }
        .navigationTitle(titleText)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("取消") { dismiss() }
            }
        }
    }

    private var titleText: String {
        switch mode {
        case .create: return "新建分类"
        case .edit: return "编辑分类"
        }
    }

    private func save() {
        guard canSave else { return }

        let target: Tag
        switch mode {
        case .edit(let tag):
            target = tag
        case .create:
            let created = Tag(name: trimmedName, colorKey: colorKey, icon: icon)
            modelContext.insert(created)
            target = created
        }

        target.name = trimmedName
        target.colorKey = colorKey
        target.icon = icon

        try? modelContext.save()
        onSave(target)
        dismiss()
    }
}
