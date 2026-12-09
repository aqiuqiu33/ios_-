import Foundation
import SwiftUI

extension Double {
    var currencyText: String {
        formatted(.currency(code: "CNY"))
    }

    var compactCurrencyText: String {
        let rounded = (self * 100).rounded() / 100
        if abs(rounded) >= 10_000 {
            let wan = (rounded / 10_000).formatted(.number.precision(.fractionLength(0...1)))
            return "\(wan)万"
        }
        return rounded.formatted(.number.precision(.fractionLength(0...2)))
    }

    var percentText: String {
        formatted(.percent.precision(.fractionLength(0...1)))
    }
}

extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
