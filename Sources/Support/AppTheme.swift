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

    /// 退役物品统一褪成灰色并降低不透明度
    func itemCardBackground(_ item: Item) -> some View {
        categoryCardBackground(item.isRetired ? AssetColor.gray.color : item.cardColor)
            .opacity(item.isRetired ? 0.55 : 1)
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

/// 轮盘选择弹层：点开一行 → 底部弹出滚轮 → 完成
struct WheelSheet<Content: View>: View {
    private let title: String
    private let content: Content

    @Environment(\.dismiss) private var dismiss

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        NavigationStack {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(AppTheme.page)
                .navigationTitle(title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("完成") { dismiss() }
                    }
                }
        }
        .presentationDetents([.height(340)])
    }
}

/// 按下时整体缩一下，给保存这类主按钮一点手感
struct PressScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

extension View {
    /// 输入框统一外观：内嵌底色，聚焦时描一圈主题色
    func editorField(_ isFocused: Bool) -> some View {
        padding(12)
            .background(AppTheme.inner, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .strokeBorder(isFocused ? AppTheme.accent : Color.clear, lineWidth: 1.5)
            }
            .animation(.easeOut(duration: 0.18), value: isFocused)
    }
}
