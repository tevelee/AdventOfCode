import Algorithms
import Utils

public final class AoC_2021_Day18: Puzzle {
    let lines: Lines

    public init(_ input: Input) {
        lines = input.lines
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public convenience init(_ input: String) {
        self.init(.text(input))
    }

    enum Node: Equatable {
        case number(Int)
        indirect case pair(left: Node, right: Node)
    }

    public func solvePart1() async throws -> Int {
        try await lines.compactMap { Self.parse(line: $0) }.reduce(add)!.magnitude
    }

    public func solvePart2() async throws -> Int {
        let values = try await lines.compactMap { Self.parse(line: $0) }.collect()
        return product(values.indices, values.indices)
            .lazy
            .filter { $0 != $1 }
            .map { self.add(left: values[$0], right: values[$1]) }
            .map(\.magnitude)
            .max()!
    }

    private static func parse(line: String) -> Node? {
        parseNode(from: line[...])
    }

    private static func parseNode(from input: Substring) -> Node? {
        if let number = Int(input) { return .number(number) }
        guard input.first == "[", input.last == "]" else { return nil }

        let pair = input.dropFirst().dropLast()
        var depth = 0
        for index in pair.indices {
            switch pair[index] {
                case "[": depth += 1
                case "]": depth -= 1
                case "," where depth == 0:
                    guard let left = parseNode(from: pair[..<index]),
                          let right = parseNode(from: pair[pair.index(after: index)...]) else { return nil }
                    return .pair(left: left, right: right)
                default: break
            }
        }
        return nil
    }

    private func add(left: Node, right: Node) -> Node {
        reduce(.pair(left: left, right: right))
    }

    private func reduce(_ node: Node) -> Node {
        var result = node
        while let iteration = result.explode() ?? result.split() {
            result = iteration
        }
        return result
    }
}

extension AoC_2021_Day18.Node: CustomStringConvertible {
    var magnitude: Int {
        switch self {
            case let .number(value): value
            case let .pair(left, right): left.magnitude * 3 + right.magnitude * 2
        }
    }

    var description: String {
        switch self {
            case let .number(value): String(value)
            case let .pair(left, right): "(\(left),\(right))"
        }
    }

    func split() -> Self? {
        switch self {
            case let .number(value) where value >= 10:
                .pair(left: .number(value / 2), right: .number(value - value / 2))
            case .number:
                nil
            case let .pair(left, right):
                if let leftSplit = left.split() {
                    .pair(left: leftSplit, right: right)
                } else if let rightSplit = right.split() {
                    .pair(left: left, right: rightSplit)
                } else {
                    nil
                }
        }
    }

    func explode() -> Self? {
        explode(depth: 0)?.value
    }

    private func explode(depth: Int) -> (value: Self, left: Int, right: Int)? {
        switch self {
            case .number:
                nil
            case let .pair(.number(left), .number(right)) where depth >= 4:
                (.number(0), left, right)
            case let .pair(left, right):
                if let explosion = left.explode(depth: depth + 1) {
                    (.pair(left: explosion.value, right: right.addToLeftMostNumber(explosion.right)), explosion.left, 0)
                } else if let explosion = right.explode(depth: depth + 1) {
                    (.pair(left: left.addToRightMostNumber(explosion.left), right: explosion.value), 0, explosion.right)
                } else {
                    nil
                }
        }
    }

    private func addToLeftMostNumber(_ value: Int) -> Self {
        guard value != 0 else { return self }
        return switch self {
            case let .pair(left, right): .pair(left: left.addToLeftMostNumber(value), right: right)
            case let .number(number): .number(number + value)
        }
    }

    private func addToRightMostNumber(_ value: Int) -> Self {
        guard value != 0 else { return self }
        return switch self {
            case let .pair(left, right): .pair(left: left, right: right.addToRightMostNumber(value))
            case let .number(number): .number(number + value)
        }
    }
}
