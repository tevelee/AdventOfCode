public final class AoC_2020_Day3: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() async throws -> Int {
        try await treesEncountered(right: 3)
    }

    public func solvePart2() async throws -> Int {
        let slopes = [Slope(right: 1), Slope(right: 3), Slope(right: 5), Slope(right: 7), Slope(right: 1, down: 2)]
        return try await treeCounts(on: slopes).product()
    }

    package func treesEncountered(right: Int, down: Int = 1) async throws -> Int {
        try await treeCounts(on: [Slope(right: right, down: down)])[0]
    }

    private func treeCounts(on slopes: [Slope]) async throws -> [Int] {
        var counts = Array(repeating: 0, count: slopes.count)
        for try await (rowNumber, row) in input.lines.enumerated() {
            for (index, slope) in slopes.enumerated() where slope.hitsTree(in: row, at: rowNumber) {
                counts[index] += 1
            }
        }
        return counts
    }
}

private struct Slope {
    let right: Int
    var down = 1

    func hitsTree(in row: String, at rowNumber: Int) -> Bool {
        guard rowNumber.isMultiple(of: down) else { return false }
        let column = (rowNumber / down * right) % row.count
        return row[relativeIndex: column] == "#"
    }
}
