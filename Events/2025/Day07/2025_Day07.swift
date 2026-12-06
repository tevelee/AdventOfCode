import Utils

public final class AoC_2025_Day7: Puzzle {
    private let start: Int
    private let splittersByRow: [Set<Int>]

    public init(_ input: Input) throws {
        let lines = try input.wholeInput.lines.map(Array.init)
        guard let start = lines.first?.firstIndex(of: "S") else { throw ParseError() }
        self.start = start
        self.splittersByRow = lines.dropFirst().map { line in
            Set(line.indices.filter { line[$0] == "^" })
        }
    }

    public func solvePart1() -> Int {
        var beams: Set<Int> = [start]
        var numberOfSplits = 0
        for splitters in splittersByRow {
            let splits = beams.intersection(splitters)
            numberOfSplits += splits.count
            beams = beams.subtracting(splitters).union(splits.flatMap { [$0 - 1, $0 + 1] })
        }
        return numberOfSplits
    }

    public func solvePart2() -> Int {
        let timelines = splittersByRow.reduce([start: 1]) { timelines, splitters in
            timelines.distributingCounts { column in
                splitters.contains(column) ? [column - 1, column + 1] : [column]
            }
        }
        return timelines.values.sum()
    }
}
