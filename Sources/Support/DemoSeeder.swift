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
        var retired: Bool = false
    }

    private struct DemoWish {
        let name: String
        let icon: String
        let price: Double
        let link: String
        let note: String
        let fulfilledDaysAgo: Int?
    }

    private static let demos: [Demo] = [
        Demo(name: "MacBook Pro 14", tag: "数码", price: 18_999, daysAgo: 996, lifespan: 1_095, residual: 0.15, formula: nil, floor: nil),
        Demo(name: "iPhone 16 Pro", tag: "数码", price: 8_999, daysAgo: 444, lifespan: 1_095, residual: 0.2, formula: nil, floor: nil),
        Demo(name: "索尼 A7M4", tag: "收藏", price: 16_999, daysAgo: 1_286, lifespan: 1_825, residual: 0.3, formula: nil, floor: nil),
        Demo(name: "戴森 V12", tag: "家电", price: 3_290, daysAgo: 700, lifespan: 1_825, residual: 0.1, formula: "max(0, price * (1 - days / lifespan))", floor: 2_500),
        Demo(name: "人体工学椅", tag: "家具", price: 9_800, daysAgo: 767, lifespan: 3_650, residual: 0.1, formula: nil, floor: nil),
        Demo(name: "始祖鸟冲锋衣", tag: "服饰", price: 5_800, daysAgo: 64, lifespan: 1_095, residual: 0.2, formula: nil, floor: nil),
        Demo(name: "Model 3", tag: "交通", price: 259_000, daysAgo: 1_574, lifespan: 3_650, residual: 0.25, formula: "price * pow(1 - rate, years)", floor: nil),
        Demo(name: "Switch OLED", tag: nil, price: 2_099, daysAgo: 349, lifespan: 1_095, residual: 0.2, formula: nil, floor: 500, retired: true)
    ]

    private static let demoWishes: [DemoWish] = [
        DemoWish(name: "iPad Pro 13", icon: "laptopcomputer", price: 10_999, link: "https://www.apple.com.cn/ipad-pro/", note: "画画和记笔记用", fulfilledDaysAgo: nil),
        DemoWish(name: "机械键盘", icon: "cpu", price: 1_299, link: "京东自营旗舰店", note: "等大促再入", fulfilledDaysAgo: nil),
        DemoWish(name: "降噪耳机", icon: "headphones", price: 2_499, link: "", note: "", fulfilledDaysAgo: 30)
    ]

    static func seedIfNeeded(in context: ModelContext) {
        guard ProcessInfo.processInfo.arguments.contains(launchArgument) else { return }

        if ((try? context.fetchCount(FetchDescriptor<Item>())) ?? 0) == 0 {
            seedItems(in: context)
        }
        if ((try? context.fetchCount(FetchDescriptor<Wish>())) ?? 0) == 0 {
            seedWishes(in: context)
        }

        try? context.save()
    }

    private static func seedItems(in context: ModelContext) {
        var tags: [String: Tag] = [:]
        for tag in (try? context.fetch(FetchDescriptor<Tag>())) ?? [] {
            tags[tag.name, default: tag] = tag
        }

        for demo in demos {
            let retiredAt = demo.retired
                ? Calendar.current.date(byAdding: .day, value: -30, to: .now)
                : nil
            context.insert(
                Item(
                    name: demo.name,
                    purchasePrice: demo.price,
                    purchaseDate: Calendar.current.date(byAdding: .day, value: -demo.daysAgo, to: .now) ?? .now,
                    lifespanDays: demo.lifespan,
                    residualRate: demo.residual,
                    formula: demo.formula ?? FormulaPreset.straightLine.expression,
                    floorPrice: demo.floor,
                    isRetired: demo.retired,
                    retiredAt: retiredAt,
                    tag: demo.tag.flatMap { tags[$0] }
                )
            )
        }
    }

    private static func seedWishes(in context: ModelContext) {
        for wish in demoWishes {
            context.insert(
                Wish(
                    name: wish.name,
                    icon: wish.icon,
                    price: wish.price,
                    link: wish.link,
                    note: wish.note,
                    isFulfilled: wish.fulfilledDaysAgo != nil,
                    fulfilledAt: wish.fulfilledDaysAgo.flatMap {
                        Calendar.current.date(byAdding: .day, value: -$0, to: .now)
                    }
                )
            )
        }
    }
}
