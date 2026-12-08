import SwiftData
import SwiftUI

struct TagManageView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query(sort: \Tag.createdAt) private var tags: [Tag]
    @Query private var items: [Item]

    @State private var editingTag: Tag?
    @State private var isCreating = false

    var body: some View {
        List {
            Section {
                ForEach(tags) { tag in
                    Button {
                        editingTag = tag
                    } label: {
                        HStack(spacing: 12) {
                            RoundedRectangle(cornerRadius: 9, style: .continuous)
                                .fill(tag.assetColor.opacity(0.18))
                                .frame(width: 36, height: 36)
                                .overlay {
                                    Image(systemName: tag.icon)
                                        .foregroundStyle(tag.assetColor)
                                }

                            VStack(alignment: .leading, spacing: 2) {
                                Text(tag.name)
                                    .font(.subheadline.weight(.medium))
                                Text("\(itemCount(tag)) 件物品")
                                    .font(.caption)
                                    .foregroundStyle(AppTheme.secondary)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(AppTheme.placeholder)
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
                .onDelete(perform: delete)
            } header: {
                Text("分类")
            } footer: {
                Text("删除分类不会删除物品，这些物品会变成「未分类」。点击分类可以改名、换颜色和图标。")
            }

            Section {
                Button("新建分类") {
                    isCreating = true
                }
            }
        }
        .navigationTitle("分类管理")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("完成") { dismiss() }
            }
        }
        .sheet(isPresented: $isCreating) {
            NavigationStack {
                TagFormView(mode: .create) { _ in }
            }
        }
        .sheet(item: $editingTag) { tag in
            NavigationStack {
                TagFormView(mode: .edit(tag)) { _ in }
            }
        }
    }

    private func itemCount(_ tag: Tag) -> Int {
        items.filter { $0.tag == tag }.count
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(tags[index])
        }
    }
}
