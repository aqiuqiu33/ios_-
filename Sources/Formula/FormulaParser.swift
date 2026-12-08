import Foundation

indirect enum FormulaExpression {
    case number(Double)
    case variable(String)
    case negation(FormulaExpression)
    case binary(FormulaExpression, FormulaBinaryOperator, FormulaExpression)
    case call(String, [FormulaExpression])
}

enum FormulaBinaryOperator: Character {
    case add = "+"
    case subtract = "-"
    case multiply = "*"
    case divide = "/"
    case modulo = "%"
    case power = "^"
}

enum FormulaParser {
    fileprivate static let maxLength = 500
    fileprivate static let maxDepth = 32
    fileprivate static let symbols: Set<Character> = ["+", "-", "*", "/", "%", "^", "(", ")", ","]

    static func parse(_ source: String) throws -> FormulaExpression {
        let normalized = normalize(source)
        guard !normalized.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw FormulaError.empty
        }
        guard normalized.count <= maxLength else {
            throw FormulaError.tooLong
        }

        var state = ParserState(tokens: try tokenize(normalized))
        let expression = try state.parseAdditive()
        guard state.current == .end else {
            throw FormulaError.syntax("无法解析“\(state.describeCurrent())”")
        }
        return expression
    }

    // 中文输入法可能打出全角符号，先统一成半角再解析
    private static func normalize(_ source: String) -> String {
        var result = String.UnicodeScalarView()
        for scalar in source.unicodeScalars {
            if scalar.value >= 0xFF01, scalar.value <= 0xFF5E {
                result.append(UnicodeScalar(scalar.value - 0xFEE0) ?? scalar)
                continue
            }
            switch scalar {
            case "×": result.append("*")
            case "÷": result.append("/")
            case "−", "–", "—": result.append("-")
            default: result.append(scalar)
            }
        }
        return String(result)
    }

    fileprivate enum Token: Equatable {
        case number(Double)
        case identifier(String)
        case symbol(Character)
        case end
    }

    fileprivate static func tokenize(_ source: String) throws -> [Token] {
        let characters = Array(source)
        var tokens: [Token] = []
        var index = 0

        while index < characters.count {
            let character = characters[index]

            if character.isWhitespace {
                index += 1
                continue
            }

            if character.isNumber || character == "." {
                var text = ""
                var dotCount = 0
                while index < characters.count, characters[index].isNumber || characters[index] == "." {
                    if characters[index] == "." { dotCount += 1 }
                    text.append(characters[index])
                    index += 1
                }
                if index < characters.count, characters[index] == "e" || characters[index] == "E" {
                    var cursor = index + 1
                    var exponent = "e"
                    if cursor < characters.count, characters[cursor] == "+" || characters[cursor] == "-" {
                        exponent.append(characters[cursor])
                        cursor += 1
                    }
                    var digits = ""
                    while cursor < characters.count, characters[cursor].isNumber {
                        digits.append(characters[cursor])
                        cursor += 1
                    }
                    if !digits.isEmpty {
                        text += exponent + digits
                        index = cursor
                    }
                }
                guard dotCount <= 1, let value = Double(text) else {
                    throw FormulaError.syntax("无法识别的数字“\(text)”")
                }
                tokens.append(.number(value))
                continue
            }

            if character.isLetter || character == "_" {
                var text = ""
                while index < characters.count,
                      characters[index].isLetter || characters[index].isNumber || characters[index] == "_" {
                    text.append(characters[index])
                    index += 1
                }
                tokens.append(.identifier(text))
                continue
            }

            if symbols.contains(character) {
                tokens.append(.symbol(character))
                index += 1
                continue
            }

            throw FormulaError.syntax("不支持的字符“\(character)”")
        }

        tokens.append(.end)
        return tokens
    }

    fileprivate struct ParserState {
        let tokens: [Token]
        var index = 0
        var depth = 0

        var current: Token { tokens[index] }

        mutating func parseAdditive() throws -> FormulaExpression {
            var left = try parseMultiplicative()
            while case .symbol(let symbol) = current, symbol == "+" || symbol == "-" {
                index += 1
                let right = try parseMultiplicative()
                left = .binary(left, symbol == "+" ? .add : .subtract, right)
            }
            return left
        }

        mutating func parseMultiplicative() throws -> FormulaExpression {
            var left = try parseUnary()
            while case .symbol(let symbol) = current, symbol == "*" || symbol == "/" || symbol == "%" {
                index += 1
                let right = try parseUnary()
                guard let op = FormulaBinaryOperator(rawValue: symbol) else {
                    throw FormulaError.syntax("不支持的运算符“\(symbol)”")
                }
                left = .binary(left, op, right)
            }
            return left
        }

        mutating func parseUnary() throws -> FormulaExpression {
            if case .symbol(let symbol) = current, symbol == "-" || symbol == "+" {
                index += 1
                let operand = try parseUnary()
                return symbol == "-" ? .negation(operand) : operand
            }
            return try parsePower()
        }

        mutating func parsePower() throws -> FormulaExpression {
            let base = try parsePrimary()
            if case .symbol(let symbol) = current, symbol == "^" {
                index += 1
                let exponent = try parseUnary()
                return .binary(base, .power, exponent)
            }
            return base
        }

        mutating func parsePrimary() throws -> FormulaExpression {
            switch current {
            case .number(let value):
                index += 1
                return .number(value)

            case .identifier(let name):
                index += 1
                guard current == .symbol("(") else {
                    return .variable(name)
                }
                index += 1
                depth += 1
                defer { depth -= 1 }
                guard depth <= FormulaParser.maxDepth else {
                    throw FormulaError.syntax("公式嵌套过深")
                }
                var arguments: [FormulaExpression] = []
                if current != .symbol(")") {
                    repeat {
                        arguments.append(try parseAdditive())
                    } while consumeComma()
                }
                try expectClosingParenthesis()
                return .call(name, arguments)

            case .symbol(let symbol) where symbol == "(":
                index += 1
                depth += 1
                defer { depth -= 1 }
                guard depth <= FormulaParser.maxDepth else {
                    throw FormulaError.syntax("公式嵌套过深")
                }
                let inner = try parseAdditive()
                try expectClosingParenthesis()
                return inner

            case .end:
                throw FormulaError.syntax("公式不完整")

            case .symbol(let symbol):
                throw FormulaError.syntax("意外的符号“\(symbol)”")
            }
        }

        private mutating func consumeComma() -> Bool {
            guard case .symbol(let symbol) = current, symbol == "," else { return false }
            index += 1
            return true
        }

        private mutating func expectClosingParenthesis() throws {
            guard current == .symbol(")") else {
                throw FormulaError.syntax("缺少右括号")
            }
            index += 1
        }

        func describeCurrent() -> String {
            switch current {
            case .number(let value): return value.formatted()
            case .identifier(let name): return name
            case .symbol(let symbol): return String(symbol)
            case .end: return "结尾"
            }
        }
    }
}
