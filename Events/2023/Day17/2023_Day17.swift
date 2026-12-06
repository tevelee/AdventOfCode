import Graphs
import Utils

private typealias Position = GridGraph.Vertex

public final class AoC_2023_Day17: Puzzle {
    private let heatLoss: [[Int]]
    private let destination: Position

    public init(_ input: Input) throws {
        heatLoss = try input.wholeInput.lines.map { $0.compactMap(\.wholeNumberValue) }
        guard let lastRow = heatLoss.last, !lastRow.isEmpty,
              heatLoss.allSatisfy({ $0.count == lastRow.count }) else { throw ParseError() }
        destination = Position(x: lastRow.count - 1, y: heatLoss.count - 1)
    }

    public func solvePart1() -> Int {
        leastHeatLoss(straightRun: 1...3)
    }

    public func solvePart2() -> Int {
        leastHeatLoss(straightRun: 4...10)
    }

    private lazy var hottestBlock = heatLoss.compactMap { $0.max() }.max() ?? 0

    private func leastHeatLoss(straightRun: ClosedRange<Int>) -> Int {
        let city = LazyIncidenceGraph(edges: { self.runs(from: $0, lengths: straightRun) })
        let start = Turn(block: Position(x: 0, y: 0), arrivedAlong: nil)
        guard start.block != destination else { return 0 }
        let losses = city.shortestDistances(
            from: start, maximumEdgeWeight: straightRun.upperBound * hottestBlock,
            weight: \.heatLoss
        )
        return Axis.allCases.compactMap { losses[Turn(block: destination, arrivedAlong: $0)] }.min() ?? 0
    }

    // A turn-to-turn edge charges for every block the crucible enters on a straight run.
    private func runs(from turn: Turn, lengths: ClosedRange<Int>) -> [Run] {
        var runs: [Run] = []
        for (direction, axis) in Axis.headings where axis != turn.arrivedAlong {
            var block = turn.block
            var heat = 0
            for length in 1...lengths.upperBound {
                block = block.moved(direction)
                guard heatLoss.indices.contains(block.y),
                      heatLoss[block.y].indices.contains(block.x) else { break }
                heat += heatLoss[block.y][block.x]
                if lengths.contains(length) {
                    let nextTurn = Turn(block: block, arrivedAlong: axis)
                    runs.append(Run(source: turn, destination: nextTurn, heatLoss: heat))
                }
            }
        }
        return runs
    }
}

private struct Run: EdgeProtocol {
    let source, destination: Turn
    let heatLoss: Int
}

private struct Turn: Hashable {
    let block: Position
    let arrivedAlong: Axis?
}

private enum Axis: CaseIterable {
    case horizontal, vertical

    static let headings: [(GridDirection, Axis)] = [
        (.up, .vertical), (.left, .horizontal), (.down, .vertical), (.right, .horizontal)
    ]
}
