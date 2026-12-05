import Utils

public final class AoC_2023_Day1 {
    private let input: Input
    private static let words = [
        "one", "two", "three", "four", "five", "six", "seven", "eight", "nine"
    ]

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        try await calibrationSum(includingWords: false)
    }

    public func solvePart2() async throws -> Int {
        try await calibrationSum(includingWords: true)
    }

    private func calibrationSum(includingWords: Bool) async throws -> Int {
        try await input.lines.sum { line in
            var first: Int?, last = 0
            // A word can end on the same letter where another begins.
            for index in line.indices {
                let digit = line[index].wholeNumberValue ?? (includingWords ? Self.spelledDigit(in: line[index...]) : nil)
                if let digit {
                    if first == nil { first = digit }
                    last = digit
                }
            }
            return 10 * (first ?? 0) + last
        }
    }

    private static func spelledDigit(in suffix: Substring) -> Int? {
        words.firstIndex(where: suffix.hasPrefix).map { $0 + 1 }
    }
}
