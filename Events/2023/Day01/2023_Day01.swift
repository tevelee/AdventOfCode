import Utils

public final class AoC_2023_Day1: Puzzle {
    private let input: Input
    private static let words = [
        "one", "two", "three", "four", "five", "six", "seven", "eight", "nine",
    ]

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        try await calibrationSum { $0.first?.wholeNumberValue }
    }

    public func solvePart2() async throws -> Int {
        try await calibrationSum { suffix in
            suffix.first?.wholeNumberValue ?? Self.spelledDigit(in: suffix)
        }
    }

    private func calibrationSum(recognizing digit: @escaping (Substring) -> Int?) async throws -> Int {
        try await input.lines.sum { line in
            let digits = line.indices.lazy.compactMap { digit(line[$0...]) }
            guard let first = digits.first, let last = digits.last else { return 0 }
            return 10 * first + last
        }
    }

    private static func spelledDigit(in suffix: Substring) -> Int? {
        words.firstIndex(where: suffix.hasPrefix).map { $0 + 1 }
    }
}
