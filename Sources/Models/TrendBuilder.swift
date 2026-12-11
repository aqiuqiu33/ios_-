import Foundation

struct MonthlyPoint: Identifiable {
    let id: String
    let label: String
    let value: Double
}

enum TrendBuilder {
    private static let calendar = Calendar(identifier: .gregorian)

    /// 从最早一件在用物品的购买月份起逐月取结算点：过去月份取月末，当月取今天
    private static func sampleDates(for items: [Item]) -> [Date] {
        guard let earliest = items.map(\.purchaseDate).min() else { return [] }
        let start = calendar.date(from: calendar.dateComponents([.year, .month], from: earliest))
        let end = calendar.date(from: calendar.dateComponents([.year, .month], from: .now))
        guard let start, let end else { return [] }

        var result: [Date] = []
        var month = start
        while month <= end {
            let nextMonth = calendar.date(byAdding: .month, value: 1, to: month) ?? month
            let monthEnd = calendar.date(byAdding: .second, value: -1, to: nextMonth) ?? month
            result.append(min(monthEnd, .now))
            month = nextMonth
        }
        return result
    }

    private static func label(for date: Date) -> String {
        let components = calendar.dateComponents([.year, .month], from: date)
        return String(format: "%02d/%02d", (components.year ?? 2000) % 100, components.month ?? 1)
    }

    /// 在用物品每天折旧合计，按月取值
    static func dailySpendTrend(of items: [Item]) -> [MonthlyPoint] {
        let inUse = items.filter { $0.isInUse }
        return sampleDates(for: inUse).map { date in
            let total = inUse
                .filter { $0.purchaseDate <= date }
                .compactMap { $0.spendPerDay(until: date) }
                .reduce(0, +)
            let label = label(for: date)
            return MonthlyPoint(id: label, label: label, value: total.roundedToCents)
        }
    }

    /// 在手资产购买成本累计，按月取值
    static func purchaseCostTrend(of items: [Item]) -> [MonthlyPoint] {
        let inUse = items.filter { $0.isInUse }
        return sampleDates(for: inUse).map { date in
            let total = inUse
                .filter { $0.purchaseDate <= date }
                .reduce(0) { $0 + $1.purchasePrice }
            let label = label(for: date)
            return MonthlyPoint(id: label, label: label, value: total.roundedToCents)
        }
    }
}
