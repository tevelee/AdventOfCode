import Utils

public final class AoC_2016_Day18 {
    private let firstRow: [Bool]
    public init(_ input: Input) throws {
        firstRow = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).map { $0 == "^" }
    }

    private func safeTiles(rows: Int) -> Int {
        guard rows > 0 else { return 0 }
        // Safe sentinels keep the two edges under the same rule as the interior.
        var current = [false] + firstRow + [false], next = current
        var total = firstRow.count(where: { !$0 })
        for _ in 1..<rows {
            for i in 1..<current.count - 1 {
                next[i] = current[i - 1] != current[i + 1]
                if !next[i] { total += 1 }
            }
            swap(&current, &next)
        }
        return total
    }

    public func solvePart1(rows: Int) -> Int { safeTiles(rows: rows) }
    public func solvePart2(rows: Int) -> Int { safeTiles(rows: rows) }
}
