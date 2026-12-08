import Foundation

enum FormulaEvaluator {
    private struct FormulaFunction {
        let arity: ClosedRange<Int>
        let apply: ([Double]) -> Double
    }

    private static let functions: [String: FormulaFunction] = [
        "min": FormulaFunction(arity: 2...2) { min($0[0], $0[1]) },
        "max": FormulaFunction(arity: 2...2) { max($0[0], $0[1]) },
        "pow": FormulaFunction(arity: 2...2) { pow($0[0], $0[1]) },
        "clamp": FormulaFunction(arity: 3...3) { min(max($0[0], $0[1]), $0[2]) },
        "abs": FormulaFunction(arity: 1...1) { abs($0[0]) },
        "sqrt": FormulaFunction(arity: 1...1) { sqrt($0[0]) },
        "round": FormulaFunction(arity: 1...1) { $0[0].rounded() },
        "floor": FormulaFunction(arity: 1...1) { $0[0].rounded(.down) },
        "ceil": FormulaFunction(arity: 1...1) { $0[0].rounded(.up) }
    ]

    static func evaluate(_ source: String, variables: [String: Double]) throws -> Double {
        let value = try evaluate(FormulaParser.parse(source), variables: variables)
        guard value.isFinite else {
            throw FormulaError.invalidResult
        }
        return value
    }

    static func evaluate(_ expression: FormulaExpression, variables: [String: Double]) throws -> Double {
        switch expression {
        case .number(let value):
            return value

        case .variable(let name):
            guard let value = variables[name] else {
                throw FormulaError.unknownVariable(name)
            }
            return value

        case .negation(let operand):
            let value = try evaluate(operand, variables: variables)
            return -value

        case .binary(let left, let op, let right):
            let lhs = try evaluate(left, variables: variables)
            let rhs = try evaluate(right, variables: variables)
            switch op {
            case .add: return lhs + rhs
            case .subtract: return lhs - rhs
            case .multiply: return lhs * rhs
            case .divide: return lhs / rhs
            case .modulo: return lhs.truncatingRemainder(dividingBy: rhs)
            case .power: return pow(lhs, rhs)
            }

        case .call(let name, let arguments):
            guard let function = functions[name] else {
                throw FormulaError.unknownFunction(name)
            }
            guard function.arity.contains(arguments.count) else {
                let expected = function.arity.lowerBound == function.arity.upperBound
                    ? "\(function.arity.lowerBound)"
                    : "\(function.arity.lowerBound)~\(function.arity.upperBound)"
                throw FormulaError.argumentCount(function: name, expected: expected)
            }
            var values: [Double] = []
            for argument in arguments {
                values.append(try evaluate(argument, variables: variables))
            }
            return function.apply(values)
        }
    }
}
