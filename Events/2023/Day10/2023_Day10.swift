import Graphs
import Utils

public final class AoC_2023_Day10 {
    private typealias Position = GridGraph.Vertex
    private let loop: [Position]

    public init(_ input: Input) throws {
        let tiles: [[Character]] = try input.wholeInput.lines.map(Array.init)
        let grid = GridGraph(width: tiles.map(\.count).max() ?? 0, height: tiles.count)

        func tile(at position: Position) -> Character {
            tiles[position.y][safe: position.x] ?? "."
        }

        guard let start = grid.vertices().first(where: { tile(at: $0) == "S" }) else {
            throw ParseError()
        }

        func opens(from pipe: Position, toward neighbor: Position) -> Bool {
            tile(at: pipe).pipeOpenings.contains { direction in
                let (dx, dy) = GridGraph.delta(for: direction)
                return pipe.x + dx == neighbor.x && pipe.y + dy == neighbor.y
            }
        }

        let pipes = grid.filterEdges { edge in
            opens(from: edge.source, toward: edge.destination)
                && opens(from: edge.destination, toward: edge.source)
        }
        loop = try Self.traceLoop(from: start, in: pipes)
    }

    public func solvePart1() -> Int {
        loop.count / 2
    }

    public func solvePart2() -> Int {
        numberOfPoints(inside: loop.map { ($0.x, $0.y) })
    }

    private static func traceLoop(from start: Position, in pipes: FilteredGraphView<GridGraph>) throws -> [Position] {
        var loop: [Position] = []
        var previous: Position?
        var current = start
        repeat {
            loop.append(current)
            guard let next = pipes.outgoingEdges(of: current).first(where: { $0.destination != previous }) else {
                throw ParseError()
            }
            previous = current
            current = next.destination
        } while current != start
        return loop
    }
}

private extension Character {
    var pipeOpenings: [GridDirection] {
        switch self {
        case "|": [.up, .down]
        case "-": [.left, .right]
        case "L": [.up, .right]
        case "J": [.up, .left]
        case "7": [.down, .left]
        case "F": [.down, .right]
        case "S": [.up, .down, .left, .right]
        default: []
        }
    }
}
