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

    var usedDays: Double {
        max(0, Date.now.timeIntervalSince(purchaseDate) / 86_400)
    }

    /// 按公式口径，从购买到今天平均每天折旧掉多少；不足一天或公式算不出值时为 nil
    var dailySpend: Double? {
        guard usedDays >= 1, let value = remainingValue() else { return nil }
        return ((purchasePrice - value) / usedDays).roundedToCents
    }

    var categoryName: String {
        tag?.name ?? Tag.uncategorizedName
    }

    var usedDaysText: String {
        "已用 \(Int(usedDays)) 天"
    }

    func remainingValue(at date: Date = .now) -> Double? {
        guard let value = try? FormulaEvaluator.evaluate(formula, variables: formulaInput.variables(at: date)) else {
            return nil
        }
        return value.roundedToCents
    }

    /// 剩余价值衰减到预期底价（含）就该提醒更换了；没填底价或公式算不出值时不提醒
    func hasReachedFloor(at date: Date = .now) -> Bool {
        guard let floorPrice, let value = remainingValue(at: date) else { return false }
        return value <= floorPrice
    }

    var formulaError: FormulaError? {
        do {
            _ = try FormulaEvaluator.evaluate(formula, variables: formulaInput.variables())
            return nil
        } catch let error as FormulaError {
            return error
        } catch {
            return .syntax(error.localizedDescription)
        }
    }
}
