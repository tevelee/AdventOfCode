import Graphs
import Utils

public final class AoC_2024_Day20 {
    private let track: Set<Position>
    private let start, end: Position
    private let width, height: Int

    public init(_ input: Input) throws {
        let lines = try input.wholeInput.lines
        var track: Set<Position> = []
        var start, end: Position?
        for (y, line) in lines.enumerated() {
            for (x, tile) in line.enumerated() where tile != "#" {
                let position = Position(x: x, y: y)
                track.insert(position)
                if tile == "S" { start = position }
                if tile == "E" { end = position }
            }
        }
        guard let start, let end else { throw ParseError() }
        self.track = track
        self.start = start
        self.end = end
        width = lines.map(\.count).max() ?? 0
        height = lines.count
    }

    private lazy var fromStart = distances(from: start)
    private lazy var toFinish = distances(from: end)

    private func distances(from origin: Position) -> [[Int?]] {
        let graph = LazyIncidenceGraph { [track] (position: Position) in
            position.neighbors.filter(track.contains)
        }
        var times = Array(repeating: Array<Int?>(repeating: nil, count: width), count: height)
        for visit in graph.search(from: origin, using: .bfs()) {
            let position = visit.currentVertex
            times[position.y][position.x] = Int(visit.depth())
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
        for position in track {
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

private struct Position: Hashable {
    let x, y: Int

    var neighbors: [Position] {
        [Position(x: x, y: y - 1), Position(x: x + 1, y: y),
         Position(x: x, y: y + 1), Position(x: x - 1, y: y)]
    }
}
