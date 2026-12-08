import SwiftData
import SwiftUI

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Item.createdAt, order: .reverse) private var items: [Item]

    @State private var searchText = ""
    @State private var filterName: String?
    @State private var isPresentingEditor = false
    @State private var isPresentingSettings = false
    @State private var editingItem: Item?

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    private var categories: [String] {
        var seen = Set<String>()
        var result: [String] = []
        for item in items where !seen.contains(item.categoryName) {
            seen.insert(item.categoryName)
            result.append(item.categoryName)
        }
        return result
    }

    private var visibleItems: [Item] {
        let keyword = searchText.trimmingCharacters(in: .whitespaces)
        return items.filter { item in
            if let filterName, item.categoryName != filterName { return false }
            if !keyword.isEmpty, !item.name.localizedCaseInsensitiveContains(keyword) { return false }
            return true
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    AssetSummaryCard(totals: AssetStatistics.totals(of: items))

                    searchField

                    if !categories.isEmpty {
                        filterChips
                    }

                    if visibleItems.isEmpty {
                        Text("没有符合条件的物品")
                            .font(.footnote)
                            .foregroundStyle(AppTheme.secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 32)
                    } else {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(visibleItems) { item in
                                NavigationLink(value: item) {
                                    ItemCardView(item: item)
                                }
                                .buttonStyle(.plain)
                                .contextMenu {
                                    Button("编辑") { editingItem = item }
                                    Button("删除", role: .destructive) { delete(item) }
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
            .background(AppTheme.page)
            .navigationTitle("我的资产")
            .navigationDestination(for: Item.self) { item in
                ItemDetailView(item: item)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        isPresentingSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingEditor = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .overlay {
                if items.isEmpty {
                    ContentUnavailableView(
                        "还没有记录物品",
                        systemImage: "shippingbox",
                        description: Text("点右上角的加号添加第一件资产")
                    )
                }
            }
            .sheet(isPresented: $isPresentingEditor) {
                NavigationStack {
                    ItemEditorView(item: nil)
                }
            }
            .sheet(item: $editingItem) { item in
                NavigationStack {
                    ItemEditorView(item: item)
                }
            }
            .sheet(isPresented: $isPresentingSettings) {
                NavigationStack {
                    TagManageView()
                }
            }
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(AppTheme.placeholder)
            TextField("搜索物品", text: $searchText)
                .autocorrectionDisabled()
            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(AppTheme.placeholder)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip(title: "全部", isSelected: filterName == nil)
                ForEach(categories, id: \.self) { name in
                    chip(title: name, isSelected: filterName == name)
                }
            }
        }
    }

    private func chip(title: String, isSelected: Bool) -> some View {
        Button {
            filterName = isSelected ? nil : title
        } label: {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(isSelected ? .white : AppTheme.secondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(isSelected ? AppTheme.accent : AppTheme.card, in: Capsule())
        }
        .buttonStyle(.plain)
    }

    private func delete(_ item: Item) {
        ImageStore.delete(fileName: item.imageFileName)
        modelContext.delete(item)
    }
}
