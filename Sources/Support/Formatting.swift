import Foundation
import SwiftUI

extension Double {
    /// 所有金额统一保留两位小数，避免合计值随浮点误差漂移
    var roundedToCents: Double {
        (self * 100).rounded() / 100
    }

    var currencyText: String {
        "￥" + roundedToCents.formatted(.number.precision(.fractionLength(2)))
    }

    var compactCurrencyText: String {
        let rounded = roundedToCents
        if abs(rounded) >= 10_000 {
            let wan = (rounded / 10_000).roundedToCents
            return "￥" + wan.formatted(.number.precision(.fractionLength(2))) + "万"
        }
        return "￥" + rounded.formatted(.number.precision(.fractionLength(2)))
    }

    var percentText: String {
        formatted(.percent.precision(.fractionLength(0...1)))
    }
}

extension Date {
    /// 界面文案整体是中文的，日期也固定按中文排版，否则设备语言为英文时会混进 "Dec 25, 2025"
    var shortDateText: String {
        formatted(.dateTime.year().month(.twoDigits).day(.twoDigits).locale(Locale(identifier: "zh_CN")))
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
