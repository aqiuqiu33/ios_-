import Foundation
import SwiftData

@Model
final class Item {
    var name: String
    var imageFileName: String?
    var purchasePrice: Double
    var purchaseDate: Date
    var lifespanDays: Int
    var residualRate: Double
    var formula: String
    var note: String
    var floorPrice: Double?
    var isFavorite: Bool
    var isRetired: Bool
    var retiredAt: Date?
    var createdAt: Date
    var updatedAt: Date
    var tag: Tag?

    init(
        name: String = "",
        imageFileName: String? = nil,
        purchasePrice: Double = 0,
        purchaseDate: Date = .now,
        lifespanDays: Int = 365,
        residualRate: Double = 0.1,
        formula: String = FormulaPreset.decliningBalance.expression,
        note: String = "",
        floorPrice: Double? = nil,
        isFavorite: Bool = false,
        isRetired: Bool = false,
        retiredAt: Date? = nil,
        tag: Tag? = nil
    ) {
        self.name = name
        self.imageFileName = imageFileName
        self.purchasePrice = purchasePrice
        self.purchaseDate = purchaseDate
        self.lifespanDays = lifespanDays
        self.residualRate = residualRate
        self.formula = formula
        self.note = note
        self.floorPrice = floorPrice
        self.isFavorite = isFavorite
        self.isRetired = isRetired
        self.retiredAt = retiredAt
        self.tag = tag
        self.createdAt = .now
        self.updatedAt = .now
    }
}

extension Item {
    var formulaInput: FormulaInput {
        FormulaInput(
            purchasePrice: purchasePrice,
            purchaseDate: purchaseDate,
            lifespanDays: lifespanDays,
            residualRate: residualRate
        )
    }

    var isInUse: Bool { !isRetired }

    /// 退役后金额属性全部停在退役那一刻，不再随时间变化
    var valueDate: Date { retiredAt ?? .now }

    func daysUsed(until date: Date) -> Double {
        max(0, date.timeIntervalSince(purchaseDate) / 86_400)
    }

    var usedDays: Double {
        daysUsed(until: valueDate)
    }

    /// 按公式口径，从购买到结算日平均每天折旧掉多少；不足一天或公式算不出值时为 nil
    func spendPerDay(until date: Date) -> Double? {
        let days = daysUsed(until: date)
        guard days >= 1, let value = remainingValue(at: date) else { return nil }
        return ((purchasePrice - value) / days).roundedToCents
    }

    var dailySpend: Double? {
        spendPerDay(until: valueDate)
    }

    var categoryName: String {
        tag?.name ?? Tag.uncategorizedName
    }

    var usedDaysText: String {
        "已用 \(Int(usedDays)) 天"
    }

    func remainingValue(at date: Date? = nil) -> Double? {
        guard let value = try? FormulaEvaluator.evaluate(formula, variables: formulaInput.variables(at: date ?? valueDate)) else {
            return nil
        }
        return value.roundedToCents
    }

    /// 剩余价值衰减到预期底价（含）就该提醒更换了；没填底价或公式算不出值时不提醒
    func hasReachedFloor(at date: Date? = nil) -> Bool {
        guard let floorPrice, let value = remainingValue(at: date) else { return false }
        return value <= floorPrice
    }

    var formulaError: FormulaError? {
        do {
            _ = try FormulaEvaluator.evaluate(formula, variables: formulaInput.variables(at: valueDate))
            return nil
        } catch let error as FormulaError {
            return error
        } catch {
            return .syntax(error.localizedDescription)
        }
    }
}
