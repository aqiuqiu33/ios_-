import SwiftUI

enum AppTheme {
    static let accent = Color(red: 0 / 255, green: 122 / 255, blue: 255 / 255)
    static let page = Color(.systemGroupedBackground)
    static let card = Color(.secondarySystemGroupedBackground)
    static let inner = Color(.tertiarySystemGroupedBackground)
    static let placeholder = Color(.tertiaryLabel)
    static let secondary = Color(.secondaryLabel)

    static let cardRadius: CGFloat = 18

    static let summaryGradient = LinearGradient(
        colors: [
            Color(red: 58 / 255, green: 58 / 255, blue: 62 / 255),
            Color(red: 22 / 255, green: 22 / 255, blue: 25 / 255)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

extension Item {
    /// 卡片底色与标签色都取自分类，未分类落到灰色
    var cardColor: Color {
        tag?.assetColor ?? AssetColor.gray.color
    }
}

extension View {
    /// 白卡上叠一层分类色，让不同类别的物品卡在网格中一眼可辨
    func categoryCardBackground(_ color: Color) -> some View {
        background {
            ZStack {
                RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous)
                    .fill(AppTheme.card)
                RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous)
                    .fill(color.opacity(0.17))
            }
        }
    }
}

struct Card<Content: View>: View {
    private let padding: CGFloat
    private let content: Content

    init(padding: CGFloat = 16, @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppTheme.card, in: RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous))
    }
}

struct PrimaryButton: View {
    private let title: String
    private let isEnabled: Bool
    private let action: () -> Void

    init(title: String, isEnabled: Bool = true, action: @escaping () -> Void) {
        self.title = title
        self.isEnabled = isEnabled
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(isEnabled ? AppTheme.accent : AppTheme.accent.opacity(0.4))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}
