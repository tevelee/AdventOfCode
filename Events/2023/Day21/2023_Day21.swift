private import Algorithms
import Utils

public final class AoC_2023_Day21: Puzzle {
    private let garden: [[Bool]]
    private let start: (row: Int, column: Int)

    public init(_ input: Input) throws {
        let rows: [[Character]] = try input.wholeInput.lines.map(Array.init)
        guard let row = rows.firstIndex(where: { $0.contains("S") }),
              let column = rows[row].firstIndex(of: "S") else { throw ParseError() }
        start = (row, column)
        garden = rows.map { $0.map { $0 != "#" } }
    }

    public func solvePart1(steps: Int) -> Int {
        let counts = reachablePlots(through: steps, repeating: false)
        return counts[steps]
    }

    public func solvePart2(steps: Int) -> Int {
        // Sample at the same offset in the repeating tile and the same step parity.
        let stride = lowestCommonMultiple(garden.count, garden[0].count, 2)
        let (target, offset) = steps.quotientAndRemainder(dividingBy: stride)
        var sampleLimit = 5
        while true {
            let lastSample = min(target, sampleLimit)
            let counts = reachablePlots(through: offset + lastSample * stride, repeating: true)
            if lastSample == target { return counts[steps] }

            let samples = (0...lastSample).map { counts[offset + $0 * stride] }
            let growth = samples.adjacentPairs().map { previous, next in next - previous }
            let secondDifferences = growth.adjacentPairs().map { previous, next in next - previous }
            let curvature = secondDifferences.last!
            if secondDifferences.suffix(3).allSatisfy({ $0 == curvature }) {
                let remaining = target - lastSample
                return samples.last! + remaining * growth.last! + remaining * (remaining + 1) / 2 * curvature
            }
            sampleLimit *= 2
        }
    }

    private func reachablePlots(through steps: Int, repeating: Bool) -> [Int] {
        let width = repeating ? 2 * steps + 1 : garden[0].count
        let height = repeating ? 2 * steps + 1 : garden.count
        let startRow = repeating ? steps : start.row
        let startColumn = repeating ? steps : start.column

        // Pad the search area with rock. Each frontier then has four addressable
        // neighbors, including tiles across the edge of the original garden.
        let rowLength = width + 2
        let columns = (0..<width).map { nonNegativeModulo(of: $0 - startColumn + start.column, by: garden[0].count) }
        let tiledRows = garden.map { row in [false] + columns.map { row[$0] } + [false] }
        let border = Array(repeating: false, count: rowLength)
        var unvisited = border
        unvisited.reserveCapacity(rowLength * (height + 2))
        for row in 0..<height {
            let tileRow = nonNegativeModulo(of: row - startRow + start.row, by: garden.count)
            unvisited.append(contentsOf: tiledRows[tileRow])
        }
        unvisited.append(contentsOf: border)

        let origin = (startRow + 1) * rowLength + startColumn + 1
        var frontier = [origin]
        unvisited[origin] = false
        let moves = [-rowLength, rowLength, -1, 1]
        var counts = Array(repeating: 0, count: steps + 1)
        counts[0] = 1
        guard steps > 0, moves.contains(where: { unvisited[origin + $0] }) else { return counts }

        // Every plot with an earlier distance of the same parity can be reached
        // again by taking one step back and forth along its path.
        for distance in 1...steps {
            var next: [Int] = []
            func visit(_ neighbor: Int) {
                if unvisited[neighbor] {
                    unvisited[neighbor] = false
                    next.append(neighbor)
                }
            }
            for plot in frontier {
                visit(plot - rowLength)
                visit(plot + rowLength)
                visit(plot - 1)
                visit(plot + 1)
            }
            counts[distance] = next.count + (distance >= 2 ? counts[distance - 2] : 0)
            frontier = next
        }
        return counts
    }
}
