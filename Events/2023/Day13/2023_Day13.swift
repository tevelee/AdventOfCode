public final class AoC_2023_Day13: Puzzle {
    private typealias Pattern = [[Character]]
    private let patterns: [Pattern]

    public init(_ input: Input) throws {
        patterns = try input.wholeInput.paragraphs.map { $0.map(Array.init) }
    }

    public func solvePart1() -> Int {
        reflectionSummary(smudges: 0)
    }

    public func solvePart2() -> Int {
        reflectionSummary(smudges: 1)
    }

    private func reflectionSummary(smudges: Int) -> Int {
        patterns.sum { pattern in
            let rowsAbove = reflection(in: pattern, smudges: smudges)
            let columnsToLeft = reflection(in: pattern.rotatedClockwise(), smudges: smudges)
            return 100 * rowsAbove + columnsToLeft
        }
    }

    private func reflection(in rows: Pattern, smudges: Int) -> Int {
        rows.indices.dropFirst().first { boundary in
            var mismatches = 0
            for (above, below) in zip(rows[..<boundary].reversed(), rows[boundary...]) {
                for (first, second) in zip(above, below) where first != second {
                    mismatches += 1
                    if mismatches > smudges { return false }
                }
            }
            return mismatches == smudges
        } ?? 0
    }
}
