import SwiftUI

struct AssetSummaryCard: View {
    let totals: AssetTotals

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text("我的资产")
                        .font(.footnote)
                        .foregroundStyle(.white.opacity(0.6))
                    Text("\(totals.inUseCount)件")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.9))
                }
                Text(totals.remainingValue.currencyText)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
            }

            HStack(spacing: 0) {
                metric(title: "总投入", value: totals.purchaseValue.compactCurrencyText)
                separator
                metric(title: "已折旧", value: totals.depreciated.compactCurrencyText)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.summaryGradient, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var separator: some View {
        Rectangle()
            .fill(.white.opacity(0.15))
            .frame(width: 1, height: 28)
    }

    private func metric(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.55))
            Text(value)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
