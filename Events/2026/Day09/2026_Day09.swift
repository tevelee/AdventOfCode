import Graphs
import Utils

public final class AoC_2026_Day9: Puzzle {
    private let partiallyRepaired: Mainboard

    public init(_ input: Input) throws {
        var board = try Mainboard(input)
        board.repairTraces()
        partiallyRepaired = board
    }

    public func solvePart1() -> Int {
        partiallyRepaired.printTime
    }

    public func solvePart2() throws -> Int {
        try partiallyRepaired.completed().printTime
    }
}

private typealias Position = GridGraph.Vertex

private struct Mainboard {
    private let traces: [Position]
    private var neighbors: GridGraph.VertexMap<Set<Position>>

    init(_ input: Input) throws {
        let rows = try input.wholeInput.split(whereSeparator: \.isNewline).map { try $0.map(Tile.parse) }
        guard let width = rows.first?.count, rows.allSatisfy({ $0.count == width }) else {
            throw ParseError("Expected a rectangular mainboard")
        }
        let grid = GridGraph(width: width, height: rows.count)
        func tile(at position: Position) -> Tile { rows[position.y][position.x] }
        let board = grid.filtered(
            includeVertex: { !tile(at: $0).openings.isEmpty },
            includeEdge: { edge in
                tile(at: edge.source).opens(from: edge.source, to: edge.destination)
                    && tile(at: edge.destination).opens(from: edge.destination, to: edge.source)
            }
        )
        traces = Array(board.vertices())
        neighbors = grid.vertexMap(repeating: [])
        for position in traces {
            neighbors[position] = Set(board.successors(of: position))
            guard neighbors[position].count >= 2 else { throw ParseError("Trace has fewer than two neighbors") }
        }
    }

    var printTime: Int {
        traces.sum { Tile.printTime(at: $0, connecting: neighbors[$0]) }
    }

    private func isResolved(_ position: Position) -> Bool { neighbors[position].count == 2 }

    private var unresolvedTraces: [Position] { traces.filter { !isResolved($0) } }

    mutating func repairTraces() {
        var pending = unresolvedTraces
        while let position = pending.popLast() {
            guard !isResolved(position) else { continue }
            let required = neighbors[position].filter(isResolved)
            guard required.count == 2 else { continue }
            for other in neighbors[position].subtracting(required) {
                neighbors[other].remove(position)
                if isResolved(other) { pending.append(contentsOf: neighbors[other]) }
            }
            neighbors[position] = required
        }
    }

    func completed() throws -> Self {
        var board = self
        while try board.excludePrematureLoops() { board.repairTraces() }
        guard board.unresolvedTraces.isEmpty else { throw ParseError("Trace deductions stalled") }
        guard board.forcedPaths().componentCount == 1 else { throw ParseError("Expected a single circuit") }
        return board
    }

    private func forcedPaths() -> DisjointSets<Position> {
        var paths = DisjointSets(traces)
        for position in traces where isResolved(position) {
            for other in neighbors[position] { paths.union(position, other) }
        }
        return paths
    }

    private mutating func excludePrematureLoops() throws -> Bool {
        let undecided = Set(unresolvedTraces)
        guard !undecided.isEmpty else { return false }
        var paths = forcedPaths()
        guard paths.componentCount > 1 else { return false }
        var changed = false
        for position in undecided {
            let excluded = neighbors[position].filter { undecided.contains($0) && paths.areConnected(position, $0) }
            guard !excluded.isEmpty else { continue }
            neighbors[position].subtract(excluded)
            guard neighbors[position].count >= 2 else { throw ParseError("No circuit visits every trace") }
            changed = true
        }
        return changed
    }
}

private struct Tile {
    let openings: [GridDirection]
    let baseTime: Int

    private static let legend: [Character: Self] = [
        "|": .init(openings: [.up, .down], baseTime: 2),
        "-": .init(openings: [.left, .right], baseTime: 3),
        "F": .init(openings: [.down, .right], baseTime: 5),
        "7": .init(openings: [.down, .left], baseTime: 7),
        "L": .init(openings: [.up, .right], baseTime: 11),
        "J": .init(openings: [.up, .left], baseTime: 13),
        "#": .init(openings: [], baseTime: 0),
        ".": .init(openings: [.up, .down, .left, .right], baseTime: 0),
    ]

    static func parse(_ symbol: Character) throws -> Self {
        guard let tile = legend[symbol] else { throw ParseError("Unknown tile: \(symbol)") }
        return tile
    }

    func opens(from position: Position, to neighbor: Position) -> Bool {
        openings.contains { position.moved($0) == neighbor }
    }

    static func printTime(at position: Position, connecting neighbors: Set<Position>) -> Int {
        guard neighbors.count == 2 else { return 0 }
        let shape = legend.values.first { tile in
            tile.openings.count == 2 && tile.openings.allSatisfy { neighbors.contains(position.moved($0)) }
        }
        return (shape?.baseTime ?? 0) * (1 + position.y + 1000 * position.x)
    }
}
