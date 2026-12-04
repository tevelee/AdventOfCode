import Graphs
import Utils

public final class AoC_2022_Day12 {
    private typealias Position = GridGraph.Vertex
    private let start: Position
    private let summit: Position
    private let elevations: [[Int]]
    private static let lowestElevation = Int(UInt8(ascii: "a"))

    public init(_ input: Input) throws {
        var start: Position?
        var summit: Position?
        elevations = try input.wholeInput.lines.enumerated().map { row, line in
            try line.enumerated().map { column, character in
                switch character {
                case "S":
                    start = Position(x: column, y: row)
                    return Self.lowestElevation
                case "E":
                    summit = Position(x: column, y: row)
                    return Int(UInt8(ascii: "z"))
                default:
                    guard let height = character.asciiValue else { throw ParseError() }
                    return Int(height)
                }
            }
        }
        guard let start, let summit else { throw ParseError() }
        self.start = start
        self.summit = summit
    }

    public func solvePart1() -> Int? {
        distancesToSummit[start]
    }

    public func solvePart2() -> Int? {
        distancesToSummit.lazy.filter { self.elevation(at: $0.key) == Self.lowestElevation }.map(\.value).min()
    }

    private func elevation(at position: Position) -> Int {
        elevations[position.y][position.x]
    }

    private lazy var distancesToSummit: [Position: Int] = {
        let grid = GridGraph(width: elevations.map(\.count).max() ?? 0, height: elevations.count)
        // Trace the hikes downhill from the summit. Each step may descend at most one elevation.
        let descents = grid.filterEdges { edge in
            guard let next = self.elevations[edge.destination.y][safe: edge.destination.x] else { return false }
            return self.elevation(at: edge.source) - next <= 1
        }
        return Dictionary(uniqueKeysWithValues: descents.search(from: summit, using: .bfs()).map {
            ($0.currentVertex, Int($0.depth()))
        })
    }()
}
