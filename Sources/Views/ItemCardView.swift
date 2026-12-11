import SwiftUI

struct ItemCardView: View {
    let item: Item

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack {
                Color.white.opacity(0.62)
                if let image = ImageStore.image(named: item.imageFileName) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: item.tag?.icon ?? "shippingbox")
                        .font(.system(size: 28))
                        .foregroundStyle(item.cardColor)
                }
            }
            .frame(height: 116)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(alignment: .topLeading) {
                if item.isRetired {
                    RetiredBadge()
                        .padding(6)
                }
            }
            .overlay(alignment: .topTrailing) {
                if item.isFavorite {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundStyle(.yellow)
                        .padding(7)
                }
            }

            Text(item.name)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)

            ItemMetaTags(item: item)

            ItemCostRows(item: item)
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .itemCardBackground(item)
    }
}

struct RetiredBadge: View {
    var body: some View {
        Text("已退役")
            .font(.caption2.weight(.medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 7)
            .padding(.vertical, 4)
            .background(AssetColor.gray.color, in: RoundedRectangle(cornerRadius: 6, style: .continuous))
    }
}

/// 卡片上的两排标签：购买时间用分类色，剩余价值用绿色标签
struct ItemMetaTags: View {
    let item: Item

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(item.purchaseDate.shortDateText)
                .font(.caption2.weight(.medium))
                .foregroundStyle(.white)
                .padding(.horizontal, 7)
                .padding(.vertical, 4)
                .background(item.cardColor, in: RoundedRectangle(cornerRadius: 6, style: .continuous))

            if let value = item.remainingValue() {
                Text(value.currencyText)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 4)
                    .background(AssetColor.green.color, in: RoundedRectangle(cornerRadius: 6, style: .continuous))
            } else {
                Text("公式有误")
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 4)
                    .background(Color.red, in: RoundedRectangle(cornerRadius: 6, style: .continuous))
            }
        }
    }
}

/// 卡片上的两项金额属性：购买时价值、按公式折算的每天花费
struct ItemCostRows: View {
    let item: Item

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            costRow("购买时价值", item.purchasePrice.currencyText)
            costRow("每天花费", item.dailySpend.map { $0.currencyText } ?? "—")
        }
        .font(.caption2)
        .foregroundStyle(AppTheme.secondary)
    }

    private func costRow(_ label: String, _ value: String) -> some View {
        HStack(spacing: 4) {
            Text(label)
            Spacer(minLength: 4)
            Text(value)
                .fontWeight(.medium)
                .foregroundStyle(.primary)
        }
    }
}
