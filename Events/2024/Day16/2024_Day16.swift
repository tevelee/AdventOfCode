import Collections
import Graphs
import Utils

private typealias Position = GridGraph.Vertex

public final class AoC_2024_Day16: Puzzle {
    private let tiles: Set<Position>
    private let start, end: Position

    public init(_ input: Input) throws {
        var tiles: Set<Position> = []
        var start: Position?
        var end: Position?
        for (row, line) in try input.wholeInput.lines.enumerated() {
            for (column, character) in line.enumerated() where character != "#" {
                let position = Position(x: column, y: row)
                tiles.insert(position)
                if character == "S" { start = position }
                if character == "E" { end = position }
            }
        }
        guard let start, let end else { throw ParseError() }
        self.tiles = tiles
        self.start = start
        self.end = end
    }

    private lazy var scores = {
        let graph = LazyIncidenceGraph { [tiles] (reindeer: Reindeer) in
            reindeer.moves.filter { tiles.contains($0.position) }
        }
        let start = Reindeer(position: start, heading: .right)
        return graph.shortestDistances(from: start, maximumEdgeWeight: Reindeer.turnCost) { edge in
            edge.source.cost(to: edge.destination)
        }
    }()

    private lazy var bestFinishes = OrderedSet<GridDirection>.orthogonal.compactMap { heading in
        let finish = Reindeer(position: end, heading: heading)
        return scores[finish].map { (reindeer: finish, score: $0) }
    }.minima(by: \.score)

    public func solvePart1() -> UInt { UInt(bestFinishes.first?.score ?? 0) }

    public func solvePart2() -> Int {
        let optimalMoves = shortestPathGraph(distancesToGoal: scores, neighbors: \.previousMoves) { current, previous in
            previous.cost(to: current)
        }
        let optimal = optimalMoves.reachableVertices(fromAnyOf: bestFinishes.map(\.reindeer))
        return Set(optimal.map(\.position)).count
    }
}

private struct Reindeer: Hashable {
    static let turnCost = 1_000
    let position: Position
    let heading: GridDirection

    var moves: [Self] {
        turns + [Self(position: position.moved(heading), heading: heading)]
    }

    var previousMoves: [Self] {
        turns + [Self(position: position.moved(heading, by: -1), heading: heading)]
    }

    private var turns: [Self] {
        let (left, right) = heading.quarterTurns
        return [left, right].map { Self(position: position, heading: $0) }
    }

    func cost(to next: Self) -> Int {
        position == next.position ? Self.turnCost : 1
    }
}
