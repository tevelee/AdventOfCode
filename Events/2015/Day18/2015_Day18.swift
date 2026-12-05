import Utils

public final class AoC_2015_Day18 {
    private let initial: [[Bool]]
    public init(_ input: Input) throws {
        initial = try input.wholeInput.lines.map { $0.map { $0 == "#" } }
        guard let width = initial.first?.count, width > 0, initial.allSatisfy({ $0.count == width }) else { throw ParseError() }
    }

    private func lights(after steps: Int, stuckCorners: Bool) -> Int {
        let height = initial.count, width = initial[0].count
        func isCorner(_ row: Int, _ column: Int) -> Bool {
            (row == 0 || row == height - 1) && (column == 0 || column == width - 1)
        }
        var grid = initial
        if stuckCorners {
            for row in [0, height - 1] {
                for column in [0, width - 1] { grid[row][column] = true }
            }
        }
        for _ in 0..<steps {
            grid = grid.indices.map { row in
                grid[row].indices.map { column in
                    if stuckCorners && isCorner(row, column) { return true }
                    var neighbors = 0
                    for y in max(0, row - 1)...min(height - 1, row + 1) {
                        for x in max(0, column - 1)...min(width - 1, column + 1) where x != column || y != row {
                            if grid[y][x] { neighbors += 1 }
                        }
                    }
                    return neighbors == 3 || (grid[row][column] && neighbors == 2)
                }
            }
        }
        return grid.sum { $0.count(where: { $0 }) }
    }

    public func solvePart1(steps: Int) -> Int { lights(after: steps, stuckCorners: false) }
    public func solvePart2(steps: Int) -> Int { lights(after: steps, stuckCorners: true) }
}
