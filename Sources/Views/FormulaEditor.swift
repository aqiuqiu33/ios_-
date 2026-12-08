import SwiftUI

struct FormulaEditor: View {
    @Binding var formula: String
    let preview: Result<Double, Error>

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            TextField("输入公式", text: $formula, axis: .vertical)
                .font(.system(.body, design: .monospaced))
                .lineLimit(2...5)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(FormulaVariable.allCases) { variable in
                        Button {
                            formula += variable.rawValue
                        } label: {
                            Text(variable.rawValue)
                                .font(.caption.monospaced())
                                .foregroundStyle(AppTheme.accent)
                                .padding(.horizontal, 11)
                                .padding(.vertical, 6)
                                .background(AppTheme.accent.opacity(0.12), in: Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Menu {
                ForEach(FormulaPreset.allCases) { preset in
                    Button(preset.title) { formula = preset.expression }
                }
            } label: {
                Label("套用常用公式", systemImage: "function")
                    .font(.subheadline)
            }

            Divider()

            switch preview {
            case .success(let value):
                HStack {
                    Text("按今天计算")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondary)
                    Spacer()
                    Text(value.currencyText)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.accent)
                }
            case .failure(let error):
                Text(error.localizedDescription)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            DisclosureGroup("可用变量与函数") {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(FormulaVariable.allCases) { variable in
                        legendRow(variable.rawValue, variable.explanation)
                    }
                    legendRow("min(a, b)", "两个数中较小的")
                    legendRow("max(a, b)", "两个数中较大的")
                    legendRow("clamp(x, 低, 高)", "把 x 限制在区间内")
                    legendRow("pow(a, b)", "a 的 b 次方")
                    legendRow("abs / sqrt", "绝对值 / 平方根")
                    legendRow("round / floor / ceil", "四舍五入 / 向下取整 / 向上取整")
                    legendRow("+ - * / % ^", "加减乘除、取余、乘方")
                }
                .padding(.top, 8)
            }
            .font(.footnote)
        }
    }

    private func legendRow(_ name: String, _ explanation: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Text(name)
                .font(.caption.monospaced())
                .foregroundStyle(AppTheme.accent)
                .frame(width: 110, alignment: .leading)
            Text(explanation)
                .font(.caption)
                .foregroundStyle(AppTheme.secondary)
            Spacer(minLength: 0)
        }
    }
}
