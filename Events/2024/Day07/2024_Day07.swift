import Utils

public final class AoC_2024_Day7: Puzzle, Sendable {
    private let equations: [Equation]

    public init(_ input: Input) throws {
        equations = try input.wholeInput.lines.map { line in
            guard let (target, operands) = line.integers.headAndTail else { throw ParseError() }
            return Equation(target: target, operands: Array(operands))
        }
    }

    public func solvePart1() -> Int {
        equations.filter { $0.canCalibrate(allowConcatenation: false) }.sum(of: \.target)
    }

    public func solvePart2() -> Int {
        equations.filter { $0.canCalibrate(allowConcatenation: true) }.sum(of: \.target)
    }
}

private struct Equation: Sendable {
    let target: Int
    let operands: [Int]

    func canCalibrate(allowConcatenation: Bool) -> Bool {
        guard !operands.isEmpty else { return false }
        let nonnegative = operands.allSatisfy { $0 >= 0 }

        func canReach(_ value: Int, through index: Int) -> Bool {
            if index == 0 { return value == operands[0] }
            if nonnegative && value < 0 { return false }
            let last = operands[index]

            if last == 0 {
                if value == 0 { return true } // Any prefix times zero is zero.
            } else if !(value == .min && last == -1) {
                let (quotient, remainder) = value.quotientAndRemainder(dividingBy: last)
                if remainder == 0 && canReach(quotient, through: index - 1) { return true }
            }
            if allowConcatenation, let prefix = value.removingDecimalSuffix(last),
               canReach(prefix, through: index - 1) { return true }
            let (difference, overflow) = value.subtractingReportingOverflow(last)
            return !overflow && canReach(difference, through: index - 1)
        }

        return canReach(target, through: operands.count - 1)
    }
}

private extension Int {
    func removingDecimalSuffix(_ operand: Int) -> Int? {
        guard operand >= 0 else { return nil }
        let digits = String(self)
        let suffix = String(operand)
        guard digits.hasSuffix(suffix) else { return nil }
        let prefix = digits.dropLast(suffix.count)
        return prefix.isEmpty ? 0 : Int(prefix)
    }
}
