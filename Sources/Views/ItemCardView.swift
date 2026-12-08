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

            Text(item.name)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)

            ItemMetaTags(item: item)
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .categoryCardBackground(item.cardColor)
    }
}

/// 卡片上的两排标签：购买时间用分类色，剩余价值用白底小字
struct ItemMetaTags: View {
    let item: Item

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(item.purchaseDate.formatted(date: .abbreviated, time: .omitted))
                .font(.caption2.weight(.medium))
                .foregroundStyle(.white)
                .padding(.horizontal, 7)
                .padding(.vertical, 4)
                .background(item.cardColor, in: RoundedRectangle(cornerRadius: 6, style: .continuous))

            if let value = item.remainingValue() {
                Text(value.currencyText)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.primary)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 4)
                    .background(
                        Color.white.opacity(0.86),
                        in: RoundedRectangle(cornerRadius: 6, style: .continuous)
                    )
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
