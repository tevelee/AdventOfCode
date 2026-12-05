import Graphs
import Utils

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

    private lazy var scores: [Reindeer: UInt] = {
        let graph = LazyIncidenceGraph { [tiles] (reindeer: Reindeer) in
            reindeer.moves.filter { tiles.contains($0.position) }
        }
        let start = Reindeer(position: start, heading: .east)
        var scores: [Reindeer: UInt] = [:]
        var finish: UInt?
        for visit in graph.search(from: start, using: .dijkstra(edgeWeight: .init { edge, _ in
            edge.source.cost(to: edge.destination)
        })) {
            let score = visit.currentDistance()
            if let finish, score > finish { break }
            let reindeer = visit.currentVertex
            scores[reindeer] = score
            if reindeer.position == end { finish = score }
        }
        return scores
    }()

    private var finishes: [Reindeer] {
        Heading.allCases.map { Reindeer(position: end, heading: $0) }
    }

    public func solvePart1() -> UInt {
        finishes.compactMap { scores[$0] }.min() ?? 0
    }

    public func solvePart2() -> Int {
        let best = solvePart1()
        var pending = finishes.filter { scores[$0] == best }
        var optimal = Set(pending)

        // Trace only moves that could have earned the best score at the next tile.
        while let reindeer = pending.popLast() {
            for previous in reindeer.previousMoves {
                if let score = scores[previous], score + previous.cost(to: reindeer) == scores[reindeer],
                   optimal.insert(previous).inserted {
                    pending.append(previous)
                }
            }
        }
        return Set(optimal.map(\.position)).count
    }
}

private struct Reindeer: Hashable {
    let position: Position
    let heading: Heading

    var moves: [Self] {
        turns + [Self(position: position.moved(heading), heading: heading)]
    }

    var previousMoves: [Self] {
        turns + [Self(position: position.moved(heading.opposite), heading: heading)]
    }

    private var turns: [Self] {
        heading.perpendicular.map { Self(position: position, heading: $0) }
    }

    func cost(to next: Self) -> UInt {
        position == next.position ? 1000 : 1
    }
}

private enum Heading: CaseIterable {
    case north, east, south, west

    var perpendicular: [Self] {
        switch self {
        case .north, .south: [.east, .west]
        case .east, .west: [.north, .south]
        }
    }

    var opposite: Self {
        switch self {
        case .north: .south
        case .east: .west
        case .south: .north
        case .west: .east
        }
    }
}

private struct Position: Hashable {
    let x, y: Int

    func moved(_ heading: Heading) -> Self {
        switch heading {
        case .north: Self(x: x, y: y - 1)
        case .east: Self(x: x + 1, y: y)
        case .south: Self(x: x, y: y + 1)
        case .west: Self(x: x - 1, y: y)
        }
    }
}
