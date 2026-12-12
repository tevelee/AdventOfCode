import Graphs
import Utils

public final class AoC_2023_Day14: Puzzle {
    private let platform: Platform

    public init(_ input: Input) throws {
        let rows: [[Tile]] = try input.wholeInput.lines.map { line in
            try line.map { character in
                guard let tile = Tile(rawValue: character) else { throw ParseError() }
                return tile
            }
        }
        let width = rows.first?.count ?? 0
        guard rows.allSatisfy({ $0.count == width }) else { throw ParseError() }
        platform = Platform(tiles: rows.flatMap(\.self), width: width, height: rows.count)
    }

    public func solvePart1() -> Int {
        var platform = platform
        platform.tilt(.north)
        return platform.northLoad
    }

    public func solvePart2() -> Int {
        let spins = Orbit(from: platform) { $0.spun() }
        return spins[1_000_000_000].northLoad
    }
}

private enum Tile: Character {
    case empty = ".", cube = "#", round = "O"
}

private enum Direction {
    case north, west, south, east
}

private struct Platform: Hashable {
    var tiles: [Tile]
    let width, height: Int

    var northLoad: Int {
        tiles.indices.reduce(0) { load, index in
            load + (tiles[index] == .round ? height - index / width : 0)
        }
    }

    func spun() -> Self {
        var next = self
        next.tilt(.north)
        next.tilt(.west)
        next.tilt(.south)
        next.tilt(.east)
        return next
    }

    mutating func tilt(_ direction: Direction) {
        switch direction {
            case .north:
                for x in 0..<width { rollLine(from: x, step: width, count: height) }
            case .west:
                for y in 0..<height { rollLine(from: y * width, step: 1, count: width) }
            case .south:
                for x in 0..<width { rollLine(from: (height - 1) * width + x, step: -width, count: height) }
            case .east:
                for y in 0..<height { rollLine(from: (y + 1) * width - 1, step: -1, count: width) }
        }
    }

    private mutating func rollLine(from start: Int, step: Int, count: Int) {
        var nextOpen = start
        var index = start
        for _ in 0..<count {
            switch tiles[index] {
                case .cube: nextOpen = index + step
                case .round:
                    if index != nextOpen { tiles.swapAt(index, nextOpen) }
                    nextOpen += step
                case .empty: break
            }
            index += step
        }
    }
}
