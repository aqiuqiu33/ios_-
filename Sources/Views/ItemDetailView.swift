import SwiftData
import SwiftUI

struct ItemDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let item: Item

    @State private var isEditing = false
    @State private var isConfirmingDelete = false

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                heroCard

                Card {
                    VStack(alignment: .leading, spacing: 12) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("当前剩余价值")
                                .font(.footnote)
                                .foregroundStyle(AppTheme.secondary)
                            if let value = item.remainingValue() {
                                Text(value.currencyText)
                                    .font(.system(.title, design: .rounded).weight(.bold))
                                    .foregroundStyle(AppTheme.accent)
                            } else {
                                Text(item.formulaError?.localizedDescription ?? "公式有误")
                                    .font(.subheadline)
                                    .foregroundStyle(.red)
                            }
                        }

                        HStack {
                            statBlock("已折旧", (item.purchasePrice - (item.remainingValue() ?? 0)).currencyText)
                            Spacer()
                            statBlock("每天花费", item.dailySpend?.currencyText ?? "—")
                            Spacer()
                            statBlock("残值", item.residualRate.percentText)
                        }
                    }
                }

                Card {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("物品信息")
                            .font(.headline)
                            .padding(.bottom, 8)

                        row("分类") {
                            CategoryChip(
                                name: item.categoryName,
                                color: item.tag?.assetColor ?? AssetColor.gray.color,
                                icon: item.tag?.icon ?? Tag.uncategorizedIcon
                            )
                        }
                        row("购买时价值") { Text(item.purchasePrice.currencyText).foregroundStyle(AppTheme.secondary) }
                        row("购入日期") {
                            Text(item.purchaseDate.shortDateText)
                                .foregroundStyle(AppTheme.secondary)
                        }
                        row("已用天数") { Text("\(Int(item.usedDays)) 天").foregroundStyle(AppTheme.secondary) }
                        row("预计寿命") { Text("\(item.lifespanDays) 天").foregroundStyle(AppTheme.secondary) }

                        if let floorPrice = item.floorPrice {
                            row("预期底价") {
                                HStack(spacing: 6) {
                                    if item.hasReachedFloor() {
                                        Text("已到底价")
                                            .font(.caption2.weight(.medium))
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 6)
                                            .padding(.vertical, 3)
                                            .background(Color.red, in: RoundedRectangle(cornerRadius: 5, style: .continuous))
                                    }
                                    Text(floorPrice.currencyText)
                                        .foregroundStyle(AppTheme.secondary)
                                }
                            }
                        }

                        if item.isRetired, let retiredAt = item.retiredAt {
                            row("退役日期") {
                                Text(retiredAt.shortDateText)
                                    .foregroundStyle(AppTheme.secondary)
                            }
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("价值公式")
                                .font(.subheadline)
                                .foregroundStyle(AppTheme.secondary)
                            Text(item.formula)
                                .font(.system(.footnote, design: .monospaced))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(10)
                                .background(AppTheme.inner, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                        }
                        .padding(.top, 8)

                        if !item.note.isEmpty {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("备注")
                                    .font(.subheadline)
                                    .foregroundStyle(AppTheme.secondary)
                                Text(item.note)
                                    .font(.subheadline)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding(.top, 10)
                        }
                    }
                }

                Button {
                    isConfirmingDelete = true
                } label: {
                    Text("删除这件物品")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal)
            .padding(.bottom, 24)
        }
        .background(AppTheme.page)
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("编辑") { isEditing = true }
            }
        }
        .safeAreaInset(edge: .bottom) {
            actionBar
        }
        .sheet(isPresented: $isEditing) {
            NavigationStack {
                ItemEditorView(item: item)
            }
        }
        .confirmationDialog(
            "确定删除这件物品吗？",
            isPresented: $isConfirmingDelete,
            titleVisibility: .visible
        ) {
            Button("删除", role: .destructive) { delete() }
        }
    }

    /// 底部导航条：只有收藏、标记退役两个功能，白卡 + 蓝卡
    private var actionBar: some View {
        HStack(spacing: 12) {
            Button {
                item.isFavorite.toggle()
                item.updatedAt = .now
                try? modelContext.save()
            } label: {
                Label(item.isFavorite ? "已收藏" : "收藏", systemImage: item.isFavorite ? "star.fill" : "star")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(item.isFavorite ? AppTheme.accent : .primary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(PressScaleButtonStyle())

            Button {
                toggleRetire()
            } label: {
                Label(
                    item.isRetired ? "恢复在用" : "标记退役",
                    systemImage: item.isRetired ? "arrow.uturn.backward" : "archivebox"
                )
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(AppTheme.accent, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(PressScaleButtonStyle())
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.regularMaterial)
    }

    @ViewBuilder
    private var heroCard: some View {
        ZStack {
            AppTheme.inner
            if let image = ImageStore.image(named: item.imageFileName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: item.tag?.icon ?? "shippingbox")
                    .font(.system(size: 44))
                    .foregroundStyle(item.tag?.assetColor ?? AppTheme.placeholder)
            }
        }
        .frame(height: 240)
        .frame(maxWidth: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous))
        .overlay(alignment: .topLeading) {
            if item.isRetired {
                RetiredBadge()
                    .padding(12)
            }
        }
        .opacity(item.isRetired ? 0.6 : 1)
    }

    private func row<Content: View>(_ label: String, @ViewBuilder value: () -> Content) -> some View {
        HStack {
            Text(label)
                .font(.subheadline)
            Spacer()
            value()
        }
        .padding(.vertical, 7)
    }

    private func statBlock(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.caption2)
                .foregroundStyle(AppTheme.secondary)
            Text(value)
                .font(.subheadline.weight(.medium))
        }
    }

    private func toggleRetire() {
        if item.isRetired {
            item.isRetired = false
            item.retiredAt = nil
        } else {
            item.isRetired = true
            item.retiredAt = .now
        }
        item.updatedAt = .now
        try? modelContext.save()
    }

    private func delete() {
        ImageStore.delete(fileName: item.imageFileName)
        modelContext.delete(item)
        dismiss()
    }
}
