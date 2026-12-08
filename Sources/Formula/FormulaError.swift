import Foundation

enum FormulaError: LocalizedError, Equatable {
    case empty
    case tooLong
    case syntax(String)
    case unknownVariable(String)
    case unknownFunction(String)
    case argumentCount(function: String, expected: String)
    case invalidResult

    var errorDescription: String? {
        switch self {
        case .empty:
            return "公式不能为空"
        case .tooLong:
            return "公式过长"
        case .syntax(let message):
            return "语法错误：\(message)"
        case .unknownVariable(let name):
            return "未知的变量“\(name)”"
        case .unknownFunction(let name):
            return "未知的函数“\(name)”"
        case .argumentCount(let function, let expected):
            return "函数“\(function)”需要 \(expected) 个参数"
        case .invalidResult:
            return "计算结果无效（可能除以了 0）"
        }
    }
}
