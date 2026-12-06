import Utils

public final class AoC_2023_Day11: Puzzle {
    private let galaxiesPerRow, galaxiesPerColumn: [Int]

    public init(_ input: Input) throws {
        let lines = try input.wholeInput.lines
        var rows: [Int] = []
        var columns = Array(repeating: 0, count: lines.first?.count ?? 0)
        for line in lines {
            var count = 0
            for (column, tile) in line.enumerated() where tile == "#" {
                columns[column] += 1
                count += 1
            }
            rows.append(count)
        }
        galaxiesPerRow = rows
        galaxiesPerColumn = columns
    }

    public func solve(expansionSize: Int) -> Int {
        func distance(along counts: [Int]) -> Int {
            let galaxies = counts.sum()
            var before = 0, distance = 0
            for count in counts {
                before += count
                // Each pair on opposite sides crosses this gap exactly once.
                let pairsCrossing = before * (galaxies - before)
                distance += pairsCrossing * (count == 0 ? expansionSize : 1)
            }
            return distance
        }
        return distance(along: galaxiesPerRow) + distance(along: galaxiesPerColumn)
    }
}
