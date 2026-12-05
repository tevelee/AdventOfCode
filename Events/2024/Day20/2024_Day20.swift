import Collections
import Graphs
import Utils

public final class AoC_2024_Day20 {
    private typealias Position = GridGraph.Vertex
    private let track: FilteredGraphView<GridGraph>
    private let start, end: Position
    private let width, height: Int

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
        width = tiles.map(\.count).max() ?? 0
        height = tiles.count
        track = GridGraph(width: width, height: height).filterVertices {
            tiles[$0.y].indices.contains($0.x) && tiles[$0.y][$0.x] != "#"
        }
    }

    private lazy var fromStart = distances(from: start)
    private lazy var toFinish = distances(from: end)

    private func distances(from origin: Position) -> [[Int?]] {
        var times = Array(repeating: Array<Int?>(repeating: nil, count: width), count: height)
        times[origin.y][origin.x] = 0
        var queue: Deque = [origin]
        while let position = queue.popFirst() {
            let arrival = times[position.y][position.x]! + 1
            for edge in track.outgoingEdges(of: position) {
                let next = edge.destination
                guard times[next.y][next.x] == nil else { continue }
                times[next.y][next.x] = arrival
                queue.append(next)
            }
        }
        return times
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
        guard duration >= 2, let raceTime = fromStart[end.y][end.x] else { return 0 }
        let remainingTimes = toFinish
        var count = 0
        for position in track.vertices() {
            guard let elapsed = fromStart[position.y][position.x] else { continue }
            for y in max(0, position.y - duration)...min(height - 1, position.y + duration) {
                let vertical = abs(y - position.y)
                let horizontal = duration - vertical
                for x in max(0, position.x - horizontal)...min(width - 1, position.x + horizontal) {
                    let cheatTime = vertical + abs(x - position.x)
                    guard cheatTime >= 2, let remaining = remainingTimes[y][x] else { continue }
                    if qualifies(raceTime - elapsed - cheatTime - remaining) { count += 1 }
                }
            }
        }
        return count
    }
}
