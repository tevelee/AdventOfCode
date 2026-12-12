import Graphs
import Utils

public final class AoC_2022_Day12: Puzzle {
    private typealias Position = GridGraph.Vertex
    private let start: Position
    private let summit: Position
    private let trailheads: [Position]
    private let grid: GridGraph
    private let elevations: [[Int]]
    private static let lowestElevation = Int(UInt8(ascii: "a"))

    public init(_ input: Input) throws {
        var start: Position?
        var summit: Position?
        var trailheads: [Position] = []
        elevations = try input.wholeInput.lines.enumerated().map { row, line in
            try line.unicodeScalars.enumerated().map { column, character in
                switch character {
                    case "S", "a":
                        let trailhead = Position(x: column, y: row)
                        trailheads.append(trailhead)
                        if character == "S" { start = trailhead }
                        return Self.lowestElevation
                    case "E":
                        summit = Position(x: column, y: row)
                        return Int(UInt8(ascii: "z"))
                    default:
                        guard character.isASCII else { throw ParseError() }
                        return Int(character.value)
                }
            }
        }
        guard let start, let summit else { throw ParseError() }
        self.start = start
        self.summit = summit
        self.trailheads = trailheads
        grid = GridGraph(covering: elevations)
    }

    public func solvePart1() -> Int? {
        distancesToSummit[start]
    }

    public func solvePart2() -> Int? {
        let distances = distancesToSummit
        return trailheads.lazy.compactMap { distances[$0] }.min()
    }

    private func elevation(at position: Position) -> Int? {
        elevations[position.y][safe: position.x]
    }

    private func canDescend(from source: Position, to destination: Position) -> Bool {
        guard let from = elevation(at: source), let to = elevation(at: destination) else { return false }
        return from - to <= 1
    }

    private lazy var distancesToSummit = grid.shortestDistances(
        from: summit,
        storingIn: grid.vertexMap(repeating: nil),
        using: .bfs().allowingTraversal(canDescend)
    )
}
