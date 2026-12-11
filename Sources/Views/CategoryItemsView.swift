import SwiftData
import SwiftUI

struct CategoryItemsView: View {
    let categoryName: String

    @Query(sort: \Item.createdAt, order: .reverse) private var items: [Item]

    private var categoryItems: [Item] {
        AssetStatistics.items(in: categoryName, of: items)
    }

    private var value: Double {
        categoryItems.reduce(0) { $0 + ($1.remainingValue() ?? 0) }.roundedToCents
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Card {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("当前价值")
                            .font(.footnote)
                            .foregroundStyle(AppTheme.secondary)
                        Text(value.currencyText)
                            .font(.title.weight(.bold))
                        Text("\(categoryItems.count) 件物品 · 总投入 \(categoryItems.reduce(0) { $0 + $1.purchasePrice }.roundedToCents.currencyText)")
                            .font(.caption)
                            .foregroundStyle(AppTheme.secondary)
                    }
                }

                ForEach(categoryItems) { item in
                    NavigationLink(value: item) {
                        ItemCardRow(item: item)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 24)
        }
        .background(AppTheme.page)
        .navigationTitle(categoryName)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: Item.self) { item in
            ItemDetailView(item: item)
        }
    }
}

struct ItemCardRow: View {
    let item: Item

    var body: some View {
        HStack(spacing: 12) {
            ItemThumbnail(
                fileName: item.imageFileName,
                size: 54,
                icon: item.tag?.icon,
                tint: Color.white.opacity(0.62)
            )

            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    Text(item.name)
                        .font(.subheadline.weight(.medium))
                        .lineLimit(1)
                    if item.isFavorite {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundStyle(.yellow)
                    }
                    if item.isRetired {
                        RetiredBadge()
                    }
                }
                ItemMetaTags(item: item)
                ItemCostRows(item: item)
            }

            Spacer(minLength: 0)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .itemCardBackground(item)
    }
}
