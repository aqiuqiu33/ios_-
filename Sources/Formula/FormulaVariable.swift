import Foundation

enum FormulaVariable: String, CaseIterable, Identifiable {
    case price
    case days
    case months
    case years
    case lifespan
    case rate

    var id: String { rawValue }

    var title: String {
        switch self {
        case .price: return "购入价"
        case .days: return "已用天数"
        case .months: return "已用月数"
        case .years: return "已用年数"
        case .lifespan: return "预计寿命（天）"
        case .rate: return "残值率"
        }
    }

    var explanation: String {
        switch self {
        case .price: return "购买时花的钱"
        case .days: return "购入日到今天的天数，含小数"
        case .months: return "已用天数 ÷ 30.44"
        case .years: return "已用天数 ÷ 365.25"
        case .lifespan: return "预计能使用多少天"
        case .rate: return "报废时还剩几成价值，0.1 表示 10%"
        }
    }
}
