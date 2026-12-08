import SwiftUI

struct ItemThumbnail: View {
    let fileName: String?
    var size: CGFloat = 56
    var icon: String?
    var tint: Color = AppTheme.inner

    var body: some View {
        Group {
            if let image = ImageStore.image(named: fileName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: icon ?? "shippingbox")
                    .font(.system(size: size * 0.4))
                    .foregroundStyle(AppTheme.placeholder)
            }
        }
        .frame(width: size, height: size)
        .background(tint)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

struct CategoryChip: View {
    let name: String
    var color: Color = AssetColor.gray.color
    var icon: String = Tag.uncategorizedIcon

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.caption2)
            Text(name)
                .font(.caption)
        }
        .foregroundStyle(color)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(color.opacity(0.15), in: Capsule())
    }
}
