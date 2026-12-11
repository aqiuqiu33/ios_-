import SwiftUI

struct FormulaEditor: View {
    @Binding var formula: String
    let preview: Result<Double, Error>

    @FocusState private var isFormulaFocused: Bool
    @State private var isPresentingPresetPicker = false

    private var currentPreset: FormulaPreset? {
        FormulaPreset.allCases.first { $0.expression == formula }
    }

    private var presetSelection: Binding<FormulaPreset> {
        Binding(
            get: { currentPreset ?? .decliningBalance },
            set: { formula = $0.expression }
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            TextField("输入公式，例如 price * (1 - days / lifespan)", text: $formula, axis: .vertical)
                .font(.system(.body, design: .monospaced))
                .lineLimit(2...5)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .focused($isFormulaFocused)
                .editorField(isFormulaFocused)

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

            Button {
                isPresentingPresetPicker = true
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "function")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(AppTheme.accent)
                    Text("常用公式")
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                    Spacer(minLength: 8)
                    Text(currentPreset?.title ?? "自定义")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondary)
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(AppTheme.placeholder)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 11)
                .background(AppTheme.inner, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .buttonStyle(.plain)
            .sheet(isPresented: $isPresentingPresetPicker) {
                WheelSheet(title: "常用公式") {
                    Picker("常用公式", selection: presetSelection) {
                        ForEach(FormulaPreset.allCases) { preset in
                            Text(preset.title).tag(preset)
                        }
                    }
                    .pickerStyle(.wheel)
                    .labelsHidden()
                }
            }

            switch preview {
            case .success(let value):
                HStack {
                    Text("按今天计算")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondary)
                    Spacer()
                    Text(value.currencyText)
                        .font(.system(.title3, design: .rounded).weight(.semibold))
                        .foregroundStyle(AppTheme.accent)
                        .contentTransition(.numericText())
                        .animation(.snappy, value: value)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(AppTheme.accent.opacity(0.1), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            case .failure(let error):
                Text(error.localizedDescription)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color.red.opacity(0.1), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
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
