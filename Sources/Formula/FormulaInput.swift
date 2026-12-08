import Foundation

struct FormulaInput {
    var purchasePrice: Double
    var purchaseDate: Date
    var lifespanDays: Int
    var residualRate: Double

    func variables(at date: Date = .now) -> [String: Double] {
        let days = max(0, date.timeIntervalSince(purchaseDate) / 86_400)
        return [
            FormulaVariable.price.rawValue: purchasePrice,
            FormulaVariable.days.rawValue: days,
            FormulaVariable.months.rawValue: days / 30.4375,
            FormulaVariable.years.rawValue: days / 365.25,
            FormulaVariable.lifespan.rawValue: Double(max(lifespanDays, 1)),
            FormulaVariable.rate.rawValue: residualRate
        ]
    }
}
