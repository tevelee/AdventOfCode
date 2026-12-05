import Utils

public final class AoC_2021_Day8 {
    private let lines: Lines

    public init(_ input: Input) {
        lines = input.lines.filter { !$0.isEmpty }.eraseToAnyAsyncSequence()
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        lines = input.lines.async.eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await lines.map(DisplayEntry.init).sum(of: \.uniqueDigitCount)
    }

    public func solvePart2() async throws -> Int {
        try await lines.map(DisplayEntry.init).map { try $0.decodedOutput() }.sum()
    }
}

private struct DisplayEntry {
    private let signals: [String]
    private let output: [String]

    init(_ line: String) throws {
        let (signals, output) = try line.split(separator: "|").elements()
        self.signals = signals.words
        self.output = output.words
    }

    var uniqueDigitCount: Int {
        output.count { [2, 3, 4, 7].contains($0.count) }
    }

    func decodedOutput() throws -> Int {
        let patterns = signals.map(Set.init)
        guard let one = patterns.first(where: { $0.count == 2 }),
              let four = patterns.first(where: { $0.count == 4 }),
              let six = patterns.first(where: { $0.count == 6 && !one.isSubset(of: $0) }) else {
            throw ParseError()
        }

        func digit(for pattern: Set<Character>) throws -> Int {
            switch pattern.count {
            case 2: return 1
            case 3: return 7
            case 4: return 4
            case 7: return 8
            case 5:
                if one.isSubset(of: pattern) { return 3 }
                return pattern.isSubset(of: six) ? 5 : 2
            case 6:
                if pattern == six { return 6 }
                return four.isSubset(of: pattern) ? 9 : 0
            default: throw ParseError()
            }
        }

        return try output.reduce(0) { value, pattern in
            try value * 10 + digit(for: Set(pattern))
        }
    }
}
