import Collections
import Graphs
import Utils

private typealias Position = GridGraph.Vertex

public final class AoC_2024_Day16 {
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

    private var finishes: [Reindeer] {
        OrderedSet<GridDirection>.orthogonal.map { Reindeer(position: end, heading: $0) }
    }

    private var bestScore: Int? { finishes.compactMap { scores[$0] }.min() }

    public func solvePart1() -> UInt { UInt(bestScore ?? 0) }

    public func solvePart2() -> Int {
        guard let best = bestScore else { return 0 }
        let bestFinishes = finishes.filter { scores[$0] == best }
        let optimalMoves = LazyIncidenceGraph { [scores] (reindeer: Reindeer) -> [Reindeer] in
            guard let targetScore = scores[reindeer] else { return [] }
            return reindeer.previousMoves.filter { previous in
                guard let score = scores[previous] else { return false }
                return score + previous.cost(to: reindeer) == targetScore
            }
        }
        let optimal = optimalMoves.reachableVertices(fromAnyOf: bestFinishes)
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
