import RegexBuilder
import Utils

public final class AoC_2022_Day4: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        try await assignmentPairs.count { first, second in
            first.contains(second) || second.contains(first)
        }
    }

    public func solvePart2() async throws -> Int {
        try await assignmentPairs.count { first, second in first.overlaps(second) }
    }

    private var assignmentPairs: some AsyncSequence<(ClosedRange<Int>, ClosedRange<Int>), any Error> {
        input.lines.compactMap { line in
            let pair = Regex {
                Capture(.integer)
                "-"
                Capture(.integer)
                ","
                Capture(.integer)
                "-"
                Capture(.integer)
            }
            guard let (_, firstStart, firstEnd, secondStart, secondEnd) = line.wholeMatch(of: pair)?.output,
                  firstStart <= firstEnd, secondStart <= secondEnd else { return nil }
            return (firstStart...firstEnd, secondStart...secondEnd)
        }
    }
}
