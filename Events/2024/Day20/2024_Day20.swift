import Graphs
import Utils

public final class AoC_2024_Day20: Puzzle {
    private typealias Position = GridGraph.Vertex
    private let track: FilteredGraphView<GridGraph>
    private let start, end: Position

    public init(_ input: Input) throws {
        let tiles: [[Character]] = try input.wholeInput.lines.map(Array.init)
        func position(of marker: Character) -> Position? {
            for (y, row) in tiles.enumerated() {
                if let x = row.firstIndex(of: marker) { return Position(x: x, y: y) }
            }
            return nil
        }
        guard let start = position(of: "S"), let end = position(of: "E") else { throw ParseError() }
        self.start = start
        self.end = end
        track = GridGraph(covering: tiles).filterVertices {
            tiles[$0.y].indices.contains($0.x) && tiles[$0.y][$0.x] != "#"
        }
    }

    private lazy var fromStart = distances(from: start)
    private lazy var toFinish = distances(from: end)

    private func distances(from origin: Position) -> GridGraph.VertexMap<Int?> {
        track.unweightedDistances(from: origin, storingIn: track.base.vertexMap(repeating: nil))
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
        let grid = track.base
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
