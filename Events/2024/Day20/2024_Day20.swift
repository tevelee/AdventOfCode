import Graphs
import Utils

public final class AoC_2024_Day20: Puzzle {
    private typealias Position = GridGraph.Vertex
    private let grid: GridGraph
    private let track: GridGraph.VertexMap<Bool>
    private let start, end: Position

    public init(_ input: Input) throws {
        let rows: [[Character]] = try input.wholeInput.lines.map(Array.init)
        grid = GridGraph(covering: rows)
        var track = grid.vertexMap(repeating: false)
        var start, end: Position?
        for (y, row) in rows.enumerated() {
            for (x, tile) in row.enumerated() where tile != "#" {
                let cell = Position(x: x, y: y)
                track[cell] = true
                switch tile {
                    case "S" where start == nil: start = cell
                    case "E" where end == nil: end = cell
                    default: break
                }
            }
        }
        guard let start, let end else { throw ParseError() }
        self.start = start
        self.end = end
        self.track = track
    }

    private lazy var fromStart = distances(from: start)
    private lazy var toFinish = distances(from: end)

    private func distances(from origin: Position) -> GridGraph.VertexMap<Int?> {
        grid.shortestDistances(
            from: origin, storingIn: grid.vertexMap(repeating: nil),
            using: .bfs().allowingTraversal { [track] _, next in track[next] }
        )
    }

    public func solvePart1() -> Int {
        countCheats(lastingAtMost: 2) { $0 >= 100 }
    }

    public func solvePart2() -> Int {
        countCheats(lastingAtMost: 20) { $0 >= 100 }
    }

    public func solve(max: Int, saves: Int) -> Int {
        countCheats(lastingAtMost: max) { $0 == saves }
    }

    private func countCheats(lastingAtMost duration: Int, saving qualifies: (Int) -> Bool) -> Int {
        guard duration >= 2, let raceTime = fromStart[end] else { return 0 }
        let elapsedTimes = fromStart
        let remainingTimes = toFinish
        var count = 0
        for position in grid.vertices() {
            guard let elapsed = elapsedTimes[position] else { continue }
            for y in max(0, position.y - duration)...min(grid.height - 1, position.y + duration) {
                let vertical = abs(y - position.y)
                let horizontal = duration - vertical
                for x in max(0, position.x - horizontal)...min(grid.width - 1, position.x + horizontal) {
                    let cheatTime = vertical + abs(x - position.x)
                    guard cheatTime >= 2, let remaining = remainingTimes[Position(x: x, y: y)] else { continue }
                    if qualifies(raceTime - elapsed - cheatTime - remaining) { count += 1 }
                }
            }
        }
        return count
    }
}
