import Graphs
import Utils

public final class AoC_2025_Day4 {
    private let rolls: FilteredGraphView<GridGraph>
    private let blockingNeighborCount = 4

    public init(_ input: Input) throws {
        let rows: [[Character]] = try input.wholeInput.lines.map(Array.init)
        let floor = GridGraph(width: rows.map(\.count).max() ?? 0, height: rows.count, allowedDirections: .all)
        rolls = floor.filterVertices { rows[$0.y][safe: $0.x] == "@" }
    }

    private lazy var neighborCounts = Dictionary(
        uniqueKeysWithValues: rolls.vertices().map { ($0, rolls.outDegree(of: $0)) }
    )

    private lazy var initiallyAccessibleRolls = neighborCounts.compactMap { roll, count in
        count < blockingNeighborCount ? roll : nil
    }

    public func solvePart1() -> Int {
        initiallyAccessibleRolls.count
    }

    public func solvePart2() -> Int {
        var remainingNeighborCounts = neighborCounts
        var accessible = initiallyAccessibleRolls

        while let roll = accessible.popLast() {
            remainingNeighborCounts.removeValue(forKey: roll)
            for edge in rolls.outgoingEdges(of: roll) {
                let neighbor = edge.destination
                guard let previousCount = remainingNeighborCounts[neighbor] else { continue }
                remainingNeighborCounts[neighbor] = previousCount - 1
                if previousCount == blockingNeighborCount {
                    accessible.append(neighbor)
                }
            }
        }
        return neighborCounts.count - remainingNeighborCounts.count
    }
}
