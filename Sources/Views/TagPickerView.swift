import SwiftData
import SwiftUI

struct TagPickerView: View {
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \Tag.createdAt) private var tags: [Tag]

    let selectedTag: Tag?
    let onSelect: (Tag?) -> Void

    @State private var isCreating = false

    var body: some View {
        List {
            Section {
                pickRow(name: "未分类", color: AssetColor.gray.color, icon: Tag.uncategorizedIcon, tag: nil)
            }

            Section("已有分类") {
                ForEach(tags) { tag in
                    pickRow(name: tag.name, color: tag.assetColor, icon: tag.icon, tag: tag)
                }
            }
        }
        .navigationTitle("选择分类")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("关闭") { dismiss() }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isCreating = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $isCreating) {
            NavigationStack {
                TagFormView(mode: .create) { tag in
                    onSelect(tag)
                    dismiss()
                }
            }
        }
    }

    private func pickRow(name: String, color: Color, icon: String, tag: Tag?) -> some View {
        Button {
            onSelect(tag)
            dismiss()
        } label: {
            HStack(spacing: 12) {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(color.opacity(0.18))
                    .frame(width: 32, height: 32)
                    .overlay {
                        Image(systemName: icon)
                            .font(.system(size: 14))
                            .foregroundStyle(color)
                    }

                Text(name)

                Spacer()

                if tag == selectedTag {
                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(AppTheme.accent)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
