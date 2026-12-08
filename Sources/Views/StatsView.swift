import Charts
import SwiftData
import SwiftUI

struct StatsView: View {
    @Query(sort: \Item.createdAt, order: .reverse) private var items: [Item]

    private var stats: [CategoryStat] {
        AssetStatistics.categories(of: items)
    }

    private var totals: AssetTotals {
        AssetStatistics.totals(of: items)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    AssetSummaryCard(totals: totals)

                    if stats.isEmpty {
                        Card {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("分类统计")
                                    .font(.headline)
                                Text("添加物品并选择分类后，这里会显示各类别的价值占比。")
                                    .font(.footnote)
                                    .foregroundStyle(AppTheme.secondary)
                            }
                        }
                    } else {
                        distributionCard
                        rankingCard
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
            .background(AppTheme.page)
            .navigationTitle("分类统计")
            .navigationDestination(for: String.self) { name in
                CategoryItemsView(categoryName: name)
            }
        }
    }

    private var distributionCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 14) {
                Text("价值分布")
                    .font(.headline)

                Chart(stats) { stat in
                    SectorMark(
                        angle: .value("价值", stat.remainingValue),
                        innerRadius: .ratio(0.66),
                        angularInset: 2
                    )
                    .cornerRadius(4)
                    .foregroundStyle(stat.color)
                }
                .chartLegend(.hidden)
                .frame(height: 170)
                .overlay {
                    VStack(spacing: 2) {
                        Text("元")
                            .font(.caption)
                            .foregroundStyle(AppTheme.secondary)
                        Text(totals.remainingValue.compactCurrencyText)
                            .font(.title3.weight(.semibold))
                    }
                }

                VStack(spacing: 10) {
                    ForEach(stats) { stat in
                        HStack(spacing: 8) {
                            Circle()
                                .fill(stat.color)
                                .frame(width: 9, height: 9)
                            Text(stat.name)
                                .font(.subheadline)
                            Spacer()
                            Text(stat.remainingValue.compactCurrencyText)
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(AppTheme.secondary)
                            Text(stat.share.percentText)
                                .font(.caption)
                                .foregroundStyle(AppTheme.placeholder)
                                .frame(width: 46, alignment: .trailing)
                        }
                    }
                }
            }
        }
    }

    private var rankingCard: some View {
        Card(padding: 4) {
            VStack(alignment: .leading, spacing: 0) {
                Text("分类排行")
                    .font(.headline)
                    .padding(.horizontal, 12)
                    .padding(.top, 12)
                    .padding(.bottom, 6)

                ForEach(stats) { stat in
                    NavigationLink(value: stat.name) {
                        HStack(spacing: 12) {
                            RoundedRectangle(cornerRadius: 9, style: .continuous)
                                .fill(stat.color.opacity(0.18))
                                .frame(width: 38, height: 38)
                                .overlay {
                                    Image(systemName: stat.icon)
                                        .foregroundStyle(stat.color)
                                }

                            VStack(alignment: .leading, spacing: 2) {
                                Text(stat.name)
                                    .font(.subheadline.weight(.medium))
                                Text("\(stat.itemCount) 件 · 占比 \(stat.share.percentText)")
                                    .font(.caption)
                                    .foregroundStyle(AppTheme.secondary)
                            }

                            Spacer()

                            Text(stat.remainingValue.currencyText)
                                .font(.subheadline.weight(.semibold))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)

                    if stat.id != stats.last?.id {
                        Divider()
                            .padding(.leading, 62)
                    }
                }
            }
        }
    }
}
