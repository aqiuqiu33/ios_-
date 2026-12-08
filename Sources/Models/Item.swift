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
        formula: String = FormulaPreset.straightLine.expression,
        note: String = "",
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

    var dailyCost: Double? {
        guard usedDays >= 1 else { return nil }
        return purchasePrice / usedDays
    }

    var categoryName: String {
        tag?.name ?? Tag.uncategorizedName
    }

    var usedDaysText: String {
        "已用 \(Int(usedDays)) 天"
    }

    func remainingValue(at date: Date = .now) -> Double? {
        try? FormulaEvaluator.evaluate(formula, variables: formulaInput.variables(at: date))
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
