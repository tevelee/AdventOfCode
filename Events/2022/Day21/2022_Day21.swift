import Utils

public final class AoC_2022_Day21: Puzzle {
    private let root: Expression

    public init(_ input: Input) throws {
        var jobs: [String: Job] = [:]
        for line in try input.wholeInput.lines {
            let fields = line.split(separator: ": ", maxSplits: 1)
            guard fields.count == 2 else { throw ParseError("Invalid monkey job: \(line)") }
            jobs[String(fields[0])] = try Job(fields[1])
        }

        func expression(for name: String) throws -> Expression {
            guard let job = jobs[name] else { throw ParseError("Unknown monkey: \(name)") }
            let result: Expression = switch job {
                case let .number(value): .number(value)
                case let .operation(left, operation, right):
                    try .operation(expression(for: left), operation, expression(for: right))
            }
            switch name {
                case "root": return result
                case "humn": return .human(result)
                default: return result.foldingConstants()
            }
        }

        root = try expression(for: "root")
    }

    public func solvePart1() -> Int {
        root.value()
    }

    public func solvePart2() -> Int {
        guard case let .operation(left, _, right) = root else { return root.value() }
        let answer: Int = switch (left, right) {
            case (.number, .number): root.value()
            case let (.number(target), _): right.humanValue(toYell: target)
            default: left.humanValue(toYell: right.value())
        }
        precondition(left.value(human: answer) == right.value(human: answer))
        return answer
    }
}

private enum Job {
    case number(Int)
    case operation(String, Operation, String)

    init(_ text: Substring) throws {
        if let number = Int(text) {
            self = .number(number)
        } else {
            let words = text.split(separator: " ")
            guard words.count == 3, let operation = Operation(rawValue: String(words[1])) else {
                throw ParseError("Invalid monkey job: \(text)")
            }
            self = .operation(String(words[0]), operation, String(words[2]))
        }
    }
}

private enum Operation: String {
    case add = "+", subtract = "-", multiply = "*", divide = "/"

    func apply(_ left: Int, _ right: Int) -> Int {
        switch self {
            case .add: left + right
            case .subtract: left - right
            case .multiply: left * right
            case .divide: left / right
        }
    }

    func leftOperand(for result: Int, givenRight right: Int) -> Int {
        switch self {
            case .add: result - right
            case .subtract: result + right
            case .multiply: result / right
            case .divide: result * right
        }
    }

    func rightOperand(for result: Int, givenLeft left: Int) -> Int {
        switch self {
            case .add: result - left
            case .subtract: left - result
            case .multiply: result / left
            case .divide: left / result
        }
    }
}

private enum Expression {
    case number(Int)
    indirect case human(Expression)
    indirect case operation(Expression, Operation, Expression)

    func foldingConstants() -> Self {
        if case let .operation(.number(left), operation, .number(right)) = self {
            .number(operation.apply(left, right))
        } else {
            self
        }
    }

    func value(human: Int? = nil) -> Int {
        switch self {
            case let .number(number): number
            case let .human(job): human ?? job.value()
            case let .operation(left, operation, right):
                operation.apply(left.value(human: human), right.value(human: human))
        }
    }

    func humanValue(toYell target: Int) -> Int {
        switch self {
            case .human: target
            case let .operation(.number(left), operation, right):
                right.humanValue(toYell: operation.rightOperand(for: target, givenLeft: left))
            case let .operation(left, operation, right):
                left.humanValue(toYell: operation.leftOperand(for: target, givenRight: right.value()))
            case .number: preconditionFailure("A constant cannot be solved for humn")
        }
    }
}
