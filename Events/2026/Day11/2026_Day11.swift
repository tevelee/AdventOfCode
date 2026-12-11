import Utils

public final class AoC_2026_Day11: Puzzle {
    private let instructions: [Instruction]

    public init(_ input: Input) throws {
        instructions = try input.wholeInput.lines.map(Instruction.init)
    }

    public func solvePart1() -> Int {
        instructions.reduce(2026) { $1.evaluate(on: $0) }
    }

    public func solvePart2() -> Int {
        instructions.reversed()
            .reduce(RangeSet(2026 ..< 2027)) { $1.combine($0) }
            .ranges
            .sum(of: \.count)
    }
}

private struct Instruction {
    let operation: Operation
    let range: Range<Int>

    init(_ line: String) throws {
        guard let match = line.wholeMatch(of: /(?<assignment>.+?)(?: if acc (?<comparison>[<>]) (?<limit>-?\d+))?/)?.output else {
            throw ParseError("Invalid instruction: \(line)")
        }
        operation = try Operation(match.assignment)
        range = switch (match.comparison, match.limit.flatMap { Int($0) }) {
            case let ("<", limit?): .min ..< limit
            case let (">", limit?): limit + 1 ..< .max
            default: .min ..< .max
        }
    }

    func evaluate(on value: Int) -> Int {
        range.contains(value) ? operation.apply(to: value) : value
    }

    func combine(_ outputs: RangeSet<Int>) -> RangeSet<Int> {
        let accepted = RangeSet(range)
        return RangeSet(outputs.ranges.map(operation.inverse.apply))
            .intersection(accepted)
            .union(outputs.subtracting(accepted))
    }
}

private enum Operation {
    case add(Int)
    case subtract(Int)

    init(_ text: Substring) throws {
        self = if let n = text.integer(matching: /acc = acc \+ (-?\d+)/) {
            .add(n)
        } else if let n = text.integer(matching: /acc = (-?\d+) - acc/) {
            .subtract(n)
        } else {
            throw ParseError("Invalid operation: \(text)")
        }
    }

    var inverse: Operation {
        switch self {
            case let .add(n): .add(-n)
            case .subtract: self // n - (n - acc) == acc
        }
    }

    func apply(to value: Int) -> Int {
        switch self {
            case let .add(n): value + n
            case let .subtract(n): n - value
        }
    }

    func apply(to range: Range<Int>) -> Range<Int> {
        let (first, last) = (apply(to: range.lowerBound), apply(to: range.upperBound - 1))
        return min(first, last) ..< max(first, last) + 1
    }
}

private extension Substring {
    func integer(matching pattern: Regex<(Substring, Substring)>) -> Int? {
        wholeMatch(of: pattern).flatMap { Int($0.1) }
    }
}
