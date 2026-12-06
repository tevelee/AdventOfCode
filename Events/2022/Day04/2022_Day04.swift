import RegexBuilder
import Utils

public final class AoC_2022_Day4: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        try await countAssignmentPairs { first, second in
            first.contains(second) || second.contains(first)
        }
    }

    public func solvePart2() async throws -> Int {
        try await countAssignmentPairs { first, second in first.overlaps(second) }
    }

    private func countAssignmentPairs(where qualifies: (ClosedRange<Int>, ClosedRange<Int>) -> Bool) async throws -> Int {
        let section = Capture(.integer)
        let pair = Regex {
            section
            "-"
            section
            ","
            section
            "-"
            section
        }
        return try await input.lines.sum { line in
            guard let (_, firstStart, firstEnd, secondStart, secondEnd) = line.wholeMatch(of: pair)?.output,
                  firstStart <= firstEnd, secondStart <= secondEnd else { return 0 }
            return qualifies(firstStart...firstEnd, secondStart...secondEnd) ? 1 : 0
        }
    }
}
