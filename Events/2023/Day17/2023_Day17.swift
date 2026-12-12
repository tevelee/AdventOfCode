import Graphs
import Utils

private typealias Position = GridGraph.Vertex

public final class AoC_2023_Day17: Puzzle {
    private let heatLoss: [[Int]]
    private let grid: GridGraph
    private let destination: Position

    public init(_ input: Input) throws {
        heatLoss = try input.wholeInput.lines.map { $0.compactMap(\.wholeNumberValue) }
        guard let lastRow = heatLoss.last, !lastRow.isEmpty,
              heatLoss.allSatisfy({ $0.count == lastRow.count }) else { throw ParseError() }
        grid = GridGraph(width: lastRow.count, height: heatLoss.count)
        destination = Position(x: lastRow.count - 1, y: heatLoss.count - 1)
    }

    public func solvePart1() -> Int {
        leastHeatLoss(straightRun: 1...3)
    }

    public func solvePart2() -> Int {
        leastHeatLoss(straightRun: 4...10)
    }

    private func leastHeatLoss(straightRun: ClosedRange<Int>) -> Int {
        let city = LazyIncidenceGraph(edges: { self.runs(from: $0, lengths: straightRun) })
        let start = Turn(block: Position(x: 0, y: 0), arrival: .start)
        let losses = city.shortestDistances(
            from: start, storingIn: HeatLosses(in: grid),
            using: .dijkstra(weight: .init { run, _ in run.heatLoss })
        )
        return losses.minimum(at: destination) ?? 0
    }

    // A turn-to-turn edge charges for every block the crucible enters on a straight run.
    private func runs(from turn: Turn, lengths: ClosedRange<Int>) -> [Run] {
        var runs: [Run] = []
        for (direction, arrival) in Arrival.headings where arrival != turn.arrival {
            let blocks = grid.ray(from: turn.block, by: GridGraph.delta(for: direction)).dropFirst()
            var heat = 0
            for (offset, block) in blocks.prefix(lengths.upperBound).enumerated() {
                let length = offset + 1
                heat += heatLoss[block.y][block.x]
                if lengths.contains(length) {
                    let nextTurn = Turn(block: block, arrival: arrival)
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

private struct Turn {
    let block: Position
    let arrival: Arrival
}

private enum Arrival: Int, CaseIterable {
    case start, horizontal, vertical

    static let headings: [(GridDirection, Arrival)] = [
        (.up, .vertical), (.left, .horizontal), (.down, .vertical), (.right, .horizontal),
    ]
}

// The legal turns at a block depend on how the crucible arrived there.
private struct HeatLosses: MutablePropertyMap {
    private var byArrival: [GridGraph.VertexMap<Int?>]

    init(in grid: GridGraph) {
        byArrival = Array(repeating: grid.vertexMap(repeating: nil), count: Arrival.allCases.count)
    }

    subscript(turn: Turn) -> Int? {
        get { byArrival[turn.arrival.rawValue][turn.block] }
        set { byArrival[turn.arrival.rawValue][turn.block] = newValue }
    }

    func minimum(at block: Position) -> Int? {
        byArrival.compactMap { $0[block] }.min()
    }
}
