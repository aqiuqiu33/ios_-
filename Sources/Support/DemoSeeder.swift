import Foundation
import SwiftData

/// 只在带启动参数时灌入演示数据，供 CI 模拟器截图使用，正常运行不受影响。
enum DemoSeeder {
    static let launchArgument = "-ItemTrackerDemoData"

    private struct Demo {
        let name: String
        let tag: String?
        let price: Double
        let daysAgo: Int
        let lifespan: Int
        let residual: Double
        let formula: String?
        let floor: Double?
    }

    private static let demos: [Demo] = [
        Demo(name: "MacBook Pro 14", tag: "数码", price: 18_999, daysAgo: 996, lifespan: 1_095, residual: 0.15, formula: nil, floor: nil),
        Demo(name: "iPhone 16 Pro", tag: "数码", price: 8_999, daysAgo: 444, lifespan: 1_095, residual: 0.2, formula: nil, floor: nil),
        Demo(name: "索尼 A7M4", tag: "收藏", price: 16_999, daysAgo: 1_286, lifespan: 1_825, residual: 0.3, formula: nil, floor: nil),
        Demo(name: "戴森 V12", tag: "家电", price: 3_290, daysAgo: 700, lifespan: 1_825, residual: 0.1, formula: "max(0, price * (1 - days / lifespan))", floor: 2_500),
        Demo(name: "人体工学椅", tag: "家具", price: 9_800, daysAgo: 767, lifespan: 3_650, residual: 0.1, formula: nil, floor: nil),
        Demo(name: "始祖鸟冲锋衣", tag: "服饰", price: 5_800, daysAgo: 64, lifespan: 1_095, residual: 0.2, formula: nil, floor: nil),
        Demo(name: "Model 3", tag: "交通", price: 259_000, daysAgo: 1_574, lifespan: 3_650, residual: 0.25, formula: "price * pow(1 - rate, years)", floor: nil),
        Demo(name: "Switch OLED", tag: nil, price: 2_099, daysAgo: 349, lifespan: 1_095, residual: 0.2, formula: nil, floor: 500)
    ]

    static func seedIfNeeded(in context: ModelContext) {
        guard ProcessInfo.processInfo.arguments.contains(launchArgument) else { return }
        guard ((try? context.fetchCount(FetchDescriptor<Item>())) ?? 0) == 0 else { return }

        var tags: [String: Tag] = [:]
        for tag in (try? context.fetch(FetchDescriptor<Tag>())) ?? [] {
            tags[tag.name, default: tag] = tag
        }

        for demo in demos {
            context.insert(
                Item(
                    name: demo.name,
                    purchasePrice: demo.price,
                    purchaseDate: Calendar.current.date(byAdding: .day, value: -demo.daysAgo, to: .now) ?? .now,
                    lifespanDays: demo.lifespan,
                    residualRate: demo.residual,
                    formula: demo.formula ?? FormulaPreset.straightLine.expression,
                    floorPrice: demo.floor,
                    tag: demo.tag.flatMap { tags[$0] }
                )
            )
        }

        try? context.save()
    }
}
