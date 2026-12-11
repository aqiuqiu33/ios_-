import Foundation
import SwiftUI

struct CategoryStat: Identifiable {
    let id: String
    let name: String
    let color: Color
    let icon: String
    let remainingValue: Double
    let purchaseValue: Double
    let itemCount: Int
    let share: Double
}

struct AssetTotals {
    var remainingValue: Double = 0
    var purchaseValue: Double = 0
    var inUseCount: Int = 0
    var totalCount: Int = 0
    var inUseDailySpend: Double = 0

    var depreciated: Double { (purchaseValue - remainingValue).roundedToCents }
}

enum AssetStatistics {
    private static let uncategorizedKey = "__uncategorized__"

    static func totals(of items: [Item]) -> AssetTotals {
        var totals = AssetTotals()
        for item in items {
            totals.remainingValue += item.remainingValue() ?? 0
            totals.purchaseValue += item.purchasePrice
            if item.isInUse {
                totals.inUseCount += 1
                totals.inUseDailySpend += item.dailySpend ?? 0
            }
        }
        totals.remainingValue = totals.remainingValue.roundedToCents
        totals.purchaseValue = totals.purchaseValue.roundedToCents
        totals.inUseDailySpend = totals.inUseDailySpend.roundedToCents
        totals.totalCount = items.count
        return totals
    }

    static func categories(of items: [Item]) -> [CategoryStat] {
        let totals = totals(of: items)
        var buckets: [String: (name: String, color: Color, icon: String, remaining: Double, purchase: Double, count: Int)] = [:]

        for item in items {
            let key = item.tag?.name ?? uncategorizedKey
            let name = item.categoryName
            let color = item.tag?.assetColor ?? AssetColor.gray.color
            let icon = item.tag?.icon ?? Tag.uncategorizedIcon
            let remaining = item.remainingValue() ?? 0

            if var bucket = buckets[key] {
                bucket.remaining += remaining
                bucket.purchase += item.purchasePrice
                bucket.count += 1
                buckets[key] = bucket
            } else {
                buckets[key] = (name, color, icon, remaining, item.purchasePrice, 1)
            }
        }

        return buckets.values
            .map { bucket in
                CategoryStat(
                    id: bucket.name,
                    name: bucket.name,
                    color: bucket.color,
                    icon: bucket.icon,
                    remainingValue: bucket.remaining.roundedToCents,
                    purchaseValue: bucket.purchase.roundedToCents,
                    itemCount: bucket.count,
                    share: totals.remainingValue > 0 ? bucket.remaining / totals.remainingValue : 0
                )
            }
            .sorted { $0.remainingValue > $1.remainingValue }
    }

    static func items(in category: String, of items: [Item]) -> [Item] {
        items.filter { $0.categoryName == category }
    }
}
