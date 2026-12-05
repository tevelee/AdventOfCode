import Graphs
import Utils

public final class AoC_2023_Day17 {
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

    // With no limits on straight runs, the cheapest route from each block is a
    // lower bound for either crucible. A reverse search charges the block left.
    private lazy var unconstrainedHeatLoss: [[UInt]] = {
        let grid = GridGraph(width: destination.x + 1, height: destination.y + 1)
        let goal = GridGraph.Vertex(x: destination.x, y: destination.y)
        let distances = grid.search(from: goal, using: .dijkstra(edgeWeight: .init { edge, _ in
            UInt(self.heatLoss[edge.source.y][edge.source.x])
        }))
        var minimum = Array(repeating: Array(repeating: UInt.zero, count: grid.width), count: grid.height)
        for visit in distances {
            let block = visit.currentVertex
            minimum[block.y][block.x] = visit.currentDistance()
        }
        return minimum
    }()

    private func leastHeatLoss(straightRun: ClosedRange<Int>) -> Int {
        // Between two turns the crucible travels in a straight line. Model the
        // whole run as an edge, charging the heat of each block it enters.
        let city = LazyIncidenceGraph(edges: { (turn: Turn) -> [Run] in
            var runs: [Run] = []
            for direction in Direction.allCases where direction.axis != turn.arrivedAlong {
                var block = turn.block
                var heat = 0
                for length in 1...straightRun.upperBound {
                    block.move(in: direction)
                    guard self.heatLoss.indices.contains(block.y),
                          self.heatLoss[block.y].indices.contains(block.x) else { break }
                    heat += self.heatLoss[block.y][block.x]
                    if straightRun.contains(length) {
                        let nextTurn = Turn(block: block, arrivedAlong: direction.axis)
                        runs.append(Run(source: turn, destination: nextTurn, heatLoss: heat))
                    }
                }
            }
            return runs
        })
        let start = Turn(block: Position(x: 0, y: 0), arrivedAlong: nil)
        let estimate = unconstrainedHeatLoss
        let routes = city.search(from: start, using: .aStar(
            edgeWeight: .init { run, _ in UInt(run.heatLoss) },
            heuristic: .init { turn, _ in estimate[turn.block.y][turn.block.x] }
        ))
        return Int(routes.first { $0.currentVertex.block == destination }?.currentDistance() ?? 0)
    }
}

private struct Run: LazyEdge {
    let source, destination: Turn
    let heatLoss: Int
}

private struct Turn: Hashable {
    let block: Position
    let arrivedAlong: Axis?
}

private enum Axis { case horizontal, vertical }

private enum Direction: CaseIterable {
    case up, left, down, right

    var axis: Axis {
        switch self {
        case .up, .down: .vertical
        case .left, .right: .horizontal
        }
    }
}

private struct Position: Hashable {
    var x, y: Int

    mutating func move(in direction: Direction) {
        switch direction {
        case .up: y -= 1
        case .left: x -= 1
        case .down: y += 1
        case .right: x += 1
        }
    }
}
