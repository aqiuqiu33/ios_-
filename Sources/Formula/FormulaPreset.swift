import Foundation

enum FormulaPreset: String, CaseIterable, Identifiable {
    case straightLine
    case decliningBalance
    case linearToZero
    case fixedResidual

    var id: String { rawValue }

    var title: String {
        switch self {
        case .straightLine: return "直线折旧（保底残值）"
        case .decliningBalance: return "余额递减"
        case .linearToZero: return "线性归零"
        case .fixedResidual: return "固定残值"
        }
    }

    var expression: String {
        switch self {
        case .straightLine: return "max(price * rate, price * (1 - days / lifespan))"
        case .decliningBalance: return "price * pow(1 - rate, years)"
        case .linearToZero: return "max(0, price * (1 - days / lifespan))"
        case .fixedResidual: return "price * rate"
        }
    }
}
